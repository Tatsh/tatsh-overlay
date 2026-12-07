# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo systemd tmpfiles

DESCRIPTION="Local AI sound effects, music, text-to-speech and voice cloning (Mirli)"
HOMEPAGE="https://mirli.app/ https://github.com/HamSanders/soundbox"
# The source is upstream's tag without the 300 MB marketing site (site/). The
# build tree carries the toolchain (tsc, Vite); the runtime tree holds only the
# server's production dependencies, which are what gets installed.
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-nosite.tar.xz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-node_modules.tar.xz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${PN}-runtime-${PV}-node_modules.tar.xz"

LICENSE="MIT"
# Bundled Node.js modules (server runtime and the compiled web interface).
LICENSE+=" 0BSD Apache-2.0 BlueOak-1.0.0 BSD BSD-2 ISC MPL-2.0 OFL-1.1"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	acct-group/soundbox
	acct-user/soundbox
	net-libs/nodejs
"
BDEPEND="net-libs/nodejs[npm]"

src_compile() {
	local -x npm_config_offline=true npm_config_update_notifier=false
	# Upstream's release build: type-check and build the UI, stage it in
	# server/web, then build the server.
	edo node scripts/build.mjs

	# The only native addon in the runtime tree.
	pushd "${WORKDIR}/${P}-runtime/node_modules/better-sqlite3" >/dev/null || die
	npm_config_nodedir="${ESYSROOT}/usr" \
		edo node "${BROOT}/usr/$(get_libdir)/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" rebuild
	[[ -f build/Release/better_sqlite3.node ]] || die "better-sqlite3 was not built"
	popd >/dev/null || die
}

src_install() {
	local app rt
	app="/usr/$(get_libdir)/${PN}"
	rt="${WORKDIR}/${P}-runtime"

	# Keep only the compiled addon from the node-gyp build tree.
	find "${rt}/node_modules/better-sqlite3/build" -mindepth 1 -maxdepth 1 ! -name Release -exec rm -r {} + || die
	find "${rt}/node_modules/better-sqlite3/build/Release" -mindepth 1 -maxdepth 1 \
		! -name better_sqlite3.node -exec rm -r {} + || die
	find server/dist -name '*.map' -delete || die

	dodir "${app}/server"
	cp -a "${rt}/node_modules" "${ED}${app}/" || die
	cp -a server/{bin,dist,package.json,web} "${ED}${app}/server/" || die
	dosym -r "${app}/server/bin/soundbox.js" /usr/bin/soundbox
	dosym -r "${app}/server/bin/soundbox-mcp.js" /usr/bin/soundbox-mcp

	# State (database, models, engines) in /var/lib/soundbox; its cache/ is
	# redirected to /var/cache/soundbox.
	newtmpfiles "${FILESDIR}/${PN}.tmpfiles" "${PN}.conf"
	systemd_dounit "${FILESDIR}/${PN}.service"
	insinto /etc
	doins "${FILESDIR}/${PN}.conf"
	# May hold the API token; systemd reads it as root.
	fperms 0600 "/etc/${PN}.conf"

	dodoc README.md docs/INSTALL-ENV.md docs/INSTALL-CONFIG.md docs/INSTALL-ENGINES.md docs/MCP.md
}

pkg_postinst() {
	tmpfiles_process "${PN}.conf"
	elog "Run 'soundbox' as a user (data in ~/.mirli), or start soundbox.service"
	elog "(data in /var/lib/soundbox, settings in /etc/soundbox.conf). Engines and"
	elog "models are downloaded on first use."
}
