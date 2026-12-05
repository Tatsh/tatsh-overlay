# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo nodejs-mod systemd

# The Node application lives in the server subdirectory of the upstream tree,
# and the node_modules archive is unpacked alongside it.
NODEJS_MOD_PREFIX="server"

DESCRIPTION="AnythingLLM server and document collector to chat with documents using LLMs"
HOMEPAGE="https://anythingllm.com/ https://github.com/Mintplex-Labs/anything-llm"
SRC_URI="https://github.com/Mintplex-Labs/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-node_modules.tar.xz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${PN}-collector-${PV}-node_modules.tar.xz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${PN}-frontend-${PV}-node_modules.tar.xz"
LICENSE="0BSD Apache-2.0 BSD BSD-2 CC0-1.0 ISC MIT PSF-2 Unlicense WTFPL-2"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="dev-libs/glib:2
	gnome-base/librsvg:2
	media-libs/freetype:2
	media-libs/giflib:=
	media-libs/harfbuzz:=
	media-libs/libjpeg-turbo:=
	media-libs/libpng:=
	media-libs/vips:=
	x11-libs/cairo
	x11-libs/gdk-pixbuf:2
	x11-libs/pango
	x11-libs/pixman"
RDEPEND="${DEPEND}
	app-text/mdpdf-nodejs
	dev-db/lancedb-nodejs
	~dev-db/prisma-engines-5.3.1
	net-libs/nodejs:=
	sci-libs/onnxruntime-node
	sys-apps/ripgrep"
BDEPEND="~dev-db/prisma-engines-5.3.1
	virtual/pkgconfig"

PATCHES=(
	"${FILESDIR}/${PN}-prisma-database-url.patch"
	"${FILESDIR}/${PN}-dump-env-to-storage-dir.patch"
	"${FILESDIR}/${PN}-listen-host.patch"
	"${FILESDIR}/${PN}-hotdir-in-storage-dir.patch"
	"${FILESDIR}/${PN}-undici-fetch.patch"
	"${FILESDIR}/${PN}-transformers-ort-tensor.patch"
)

src_prepare() {
	nodejs-mod_src_prepare

	# Native modules come from their own packages (linked in src_install), and
	# the rest of the prebuilt binaries are for other platforms or the Bare
	# runtime. flow-bin is an unused development tool.
	rm -r server/node_modules/@{lancedb/lancedb,mintplex-labs/mdpdf}-linux-x64-{gnu,musl} \
		{server,collector}/node_modules/onnxruntime-node \
		server/node_modules/bare-{fs,os}/prebuilds frontend/node_modules/flow-bin || die

	# Do not bake the build environment into the web interface.
	sed -e 's/"process.env": process.env/"process.env": { NODE_ENV: "production" }/' \
		-i frontend/vite.config.js || die

	# Node.js 25 removed buffer.SlowBuffer.
	sed -e "s/require('buffer').SlowBuffer;/require('buffer').SlowBuffer || Buffer;/" \
		-i server/node_modules/buffer-equal-constant-time/index.js || die
}

src_compile() {
	# Native addons (canvas, sharp) are built against the system libraries.
	# sharp adds /usr/lib/pkgconfig to the search path, which holds the 32-bit
	# glib-2.0.pc on multilib systems; the native one has to come first.
	local -x PKG_CONFIG_PATH
	PKG_CONFIG_PATH="${ESYSROOT}/usr/$(get_libdir)/pkgconfig"
	local NODEJS_MOD_PREFIX addon
	for NODEJS_MOD_PREFIX in server collector; do
		nodejs-mod_src_compile
	done
	# The eclass does not stop when node-gyp fails.
	for addon in server/node_modules/canvas/build/Release/canvas \
		server/node_modules/sharp/build/Release/sharp-linux-x64 \
		collector/node_modules/sharp/src/build/Release/sharp-linux-x64 \
		collector/node_modules/@xenova/transformers/node_modules/sharp/build/Release/sharp-linux-x64; do
		[[ -f ${addon}.node ]] || die "${addon}.node was not built"
	done

	# Generate the Prisma client (node_modules/.prisma/client) offline.
	pushd server >/dev/null || die
	HOME="${T}" CHECKPOINT_DISABLE=1 PRISMA_HIDE_UPDATE_MESSAGE=1 \
		PRISMA_ENGINES_CHECKSUM_IGNORE_MISSING=1 \
		PRISMA_QUERY_ENGINE_LIBRARY="${ESYSROOT}/usr/$(get_libdir)/prisma-engines/libquery_engine.so.node" \
		PRISMA_SCHEMA_ENGINE_BINARY="${ESYSROOT}/usr/bin/schema-engine" \
		edo node node_modules/prisma/build/index.js generate --schema=prisma/schema.prisma
	# The client gets a copy of the engine; the system one is used instead.
	rm -f node_modules/.prisma/client/libquery_engine*.so.node || die
	popd >/dev/null || die

	# The web interface, served by the server from server/public.
	pushd frontend >/dev/null || die
	edo node node_modules/vite/bin/vite.js build
	edo node scripts/postbuild.js
	popd >/dev/null || die
	mv frontend/dist server/public || die
}

src_install() {
	local app d
	app="/usr/$(get_libdir)/${PN}"

	# Uploads and temporary files go to STORAGE_DIR (see the hotdir patch).
	rm -r collector/{hotdir,storage,__tests__} server/__tests__ \
		server/node_modules/canvas/build/Release/canvas-postbuild.node \
		collector/node_modules/sharp/node_modules/node-addon-api || die
	# Build leftovers.
	for d in server/node_modules/{canvas,sharp}/build \
		collector/node_modules/sharp/src/build \
		collector/node_modules/@xenova/transformers/node_modules/sharp/build; do
		find "${d}" -mindepth 1 -maxdepth 1 ! -name Release -exec rm -r {} + || die
		find "${d}/Release" -mindepth 1 -maxdepth 1 ! -name '*.node' -exec rm -r {} + || die
	done

	dodir "${app}"
	for d in server collector; do
		cp -r "${d}" "${ED}${app}/" || die
	done
	find "${ED}${app}" -maxdepth 2 \( -name '.*' -o -name yarn.lock -o -name nodemon.json \
		-o -name 'eslint.config.*' -o -name jsconfig.json \) -delete || die
	dosym -r /usr/bin/rg "${app}/server/node_modules/@vscode/ripgrep/bin/rg"
	local m nm
	nm="/usr/$(get_libdir)/node_modules"
	for m in @lancedb/lancedb-linux-x64-gnu @mintplex-labs/mdpdf-linux-x64-gnu onnxruntime-node; do
		dosym -r "${nm}/${m}" "${app}/server/node_modules/${m}"
	done
	dosym -r "${nm}/onnxruntime-node" "${app}/collector/node_modules/onnxruntime-node"

	local bin
	for bin in ${PN} ${PN}-collector; do
		sed -e "s|@APPDIR@|${EPREFIX}${app}|g; s|@BINDIR@|${EPREFIX}/usr/bin|g" \
			-e "s|@ENGINES@|${EPREFIX}/usr/$(get_libdir)/prisma-engines|g" "${FILESDIR}/${bin}.sh" | newbin - "${bin}"
		systemd_dounit "${FILESDIR}/${bin}.service"
	done

	dodoc README.md server/.env.example
}

pkg_postinst() {
	elog "Start the server and the document collector with"
	elog "  systemctl enable --now ${PN}.service"
	elog "They run as a dynamic user, keep their data in /var/lib/${PN} and listen on"
	elog "127.0.0.1 only; the web interface is at http://127.0.0.1:3001/. Or run ${PN}"
	elog "and ${PN}-collector as your own user (data in \${XDG_DATA_HOME}/${PN}, see"
	elog "STORAGE_DIR). Settings are kept in the .env file of the storage folder."
}
