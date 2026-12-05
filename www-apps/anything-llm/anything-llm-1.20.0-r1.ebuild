# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo nodejs-mod systemd

# The Node application lives in the server subdirectory of the upstream tree,
# and the node_modules archive is unpacked alongside it.
NODEJS_MOD_PREFIX="server"

# Engines of Prisma 5.3.1 (@prisma/engines-version), which the server pins.
# dev-db/prisma-engines 7 no longer builds the Node-API query engine library.
PRISMA_COMMIT="61e140623197a131c2a6189271ffee05a7aa9a59"
PRISMA_PLATFORM="debian-openssl-3.0.x"
PRISMA_URI="https://binaries.prisma.sh/all_commits/${PRISMA_COMMIT}/${PRISMA_PLATFORM}"

DESCRIPTION="AnythingLLM server and document collector to chat with documents using LLMs"
HOMEPAGE="https://anythingllm.com/ https://github.com/Mintplex-Labs/anything-llm"
SRC_URI="https://github.com/Mintplex-Labs/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-node_modules.tar.xz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${PN}-collector-${PV}-node_modules.tar.xz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${PN}-frontend-${PV}-node_modules.tar.xz
	${PRISMA_URI}/libquery_engine.so.node.gz -> prisma-5.3.1-libquery_engine.so.node.gz
	${PRISMA_URI}/schema-engine.gz -> prisma-5.3.1-schema-engine.gz"
LICENSE="0BSD Apache-2.0 BSD BSD-2 CC0-1.0 ISC MIT PSF-2 Unlicense WTFPL-2"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="strip"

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
	dev-libs/openssl:0/3
	net-libs/nodejs:=
	sys-apps/ripgrep"
BDEPEND="virtual/pkgconfig"

PATCHES=(
	"${FILESDIR}/${PN}-prisma-database-url.patch"
	"${FILESDIR}/${PN}-dump-env-to-storage-dir.patch"
	"${FILESDIR}/${PN}-listen-host.patch"
	"${FILESDIR}/${PN}-hotdir-in-storage-dir.patch"
	"${FILESDIR}/${PN}-undici-fetch.patch"
)

QA_PREBUILT="usr/lib*/${PN}/*"

src_prepare() {
	nodejs-mod_src_prepare

	local engines="server/node_modules/@prisma/engines"
	cp "${WORKDIR}/prisma-5.3.1-libquery_engine.so.node" \
		"${engines}/libquery_engine-${PRISMA_PLATFORM}.so.node" || die
	cp "${WORKDIR}/prisma-5.3.1-schema-engine" "${engines}/schema-engine-${PRISMA_PLATFORM}" || die
	chmod +x "${engines}/schema-engine-${PRISMA_PLATFORM}" || die

	# Prebuilt binaries for other platforms. bare-fs and bare-os are for the
	# Bare runtime only.
	rm -r server/node_modules/@{lancedb/lancedb,mintplex-labs/mdpdf}-linux-x64-musl \
		server/node_modules/bare-{fs,os}/prebuilds || die
	# The binding requires OrtGetApiBase@VERS_1.14.0, which only the bundled
	# libonnxruntime provides.
	local ort
	for ort in {server,collector}/node_modules/onnxruntime-node/bin/napi-v3; do
		rm -r "${ort}"/{darwin,win32,linux/arm64} || die
	done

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
	local engines="${S}/server/node_modules/@prisma/engines"
	pushd server >/dev/null || die
	HOME="${T}" CHECKPOINT_DISABLE=1 PRISMA_HIDE_UPDATE_MESSAGE=1 \
		PRISMA_ENGINES_CHECKSUM_IGNORE_MISSING=1 \
		PRISMA_QUERY_ENGINE_LIBRARY="${engines}/libquery_engine-${PRISMA_PLATFORM}.so.node" \
		PRISMA_SCHEMA_ENGINE_BINARY="${engines}/schema-engine-${PRISMA_PLATFORM}" \
		edo node node_modules/prisma/build/index.js generate --schema=prisma/schema.prisma
	popd >/dev/null || die

	# The web interface, served by the server from server/public.
	pushd frontend >/dev/null || die
	edo node node_modules/vite/bin/vite.js build
	edo node scripts/postbuild.js
	popd >/dev/null || die
	mv frontend/dist server/public || die
}

src_install() {
	local app d f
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
	# Use the engine in @prisma/engines instead of a second copy.
	f="node_modules/.prisma/client/libquery_engine-${PRISMA_PLATFORM}.so.node"
	if [[ -f server/${f} ]]; then
		rm "server/${f}" || die
		ln -s "../../@prisma/engines/${f##*/}" "server/${f}" || die
	fi

	dodir "${app}"
	for d in server collector; do
		cp -r "${d}" "${ED}${app}/" || die
	done
	find "${ED}${app}" -maxdepth 2 \( -name '.*' -o -name yarn.lock -o -name nodemon.json \
		-o -name 'eslint.config.*' -o -name jsconfig.json \) -delete || die
	dosym -r /usr/bin/rg "${app}/server/node_modules/@vscode/ripgrep/bin/rg"

	local bin
	for bin in ${PN} ${PN}-collector; do
		sed -e "s|@APPDIR@|${EPREFIX}${app}|g" "${FILESDIR}/${bin}.sh" | newbin - "${bin}"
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
