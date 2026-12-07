# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo nodejs-mod systemd tmpfiles

DESCRIPTION="Self-hosted start page for your server"
HOMEPAGE="https://github.com/pawelmalak/flame"
SRC_URI="https://github.com/pawelmalak/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-node_modules.tar.xz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${PN}-client-${PV}-node_modules.tar.xz"

LICENSE="MIT"
# Bundled Node.js modules (server runtime and the compiled web interface).
LICENSE+=" 0BSD Apache-2.0 BlueOak-1.0.0 BSD BSD-2 CC-BY-4.0 CC0-1.0 ISC MPL-2.0 PSF-2 Unlicense WTFPL-2"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="dev-db/sqlite:3"
RDEPEND="${DEPEND}
	acct-group/flame
	acct-user/flame
	net-libs/nodejs"

PATCHES=(
	# Lets the external SQLite live in lib64 (set via npm_config_sqlite_libdir).
	"${FILESDIR}/${PN}-sqlite3-libdir.patch"
	"${FILESDIR}/${PN}-buffer-equal-constant-time-node25.patch"
)

src_compile() {
	# Build the sqlite3 addon against the system SQLite, not its bundled copy.
	local -x npm_config_sqlite="${EPREFIX}/usr"
	local -x npm_config_sqlite_libdir
	npm_config_sqlite_libdir="${EPREFIX}/usr/$(get_libdir)"
	nodejs-mod_src_compile
	# The eclass does not stop when node-gyp fails.
	[[ -f node_modules/sqlite3/build/Release/node_sqlite3.node ]] || die "sqlite3 addon was not built"

	# The web interface, served by the server from public/.
	pushd client >/dev/null || die
	CI=false GENERATE_SOURCEMAP=false DISABLE_ESLINT_PLUGIN=true BROWSERSLIST_IGNORE_OLD_DATA=1 \
		edo node node_modules/react-scripts/bin/react-scripts.js build
	popd >/dev/null || die
}

src_install() {
	local app
	app="/usr/$(get_libdir)/${PN}"

	# Only the compiled addon is needed at runtime; drop build leftovers and the
	# bundled SQLite sources.
	find node_modules/sqlite3/build -mindepth 1 -maxdepth 1 ! -name Release -exec rm -r {} + || die
	find node_modules/sqlite3/build/Release -mindepth 1 -maxdepth 1 ! -name '*.node' -exec rm -r {} + || die
	rm -r node_modules/sqlite3/deps || die
	# Replaced by a symlink into the state directory below.
	rm client/build/flame.css || die

	dodir "${app}"
	cp -r api.js server.js Socket.js Sockets.js controllers db middleware models routes utils \
		node_modules package.json "${ED}${app}/" || die
	cp -r client/build "${ED}${app}/public" || die

	# Flame writes its config, database and uploads to data/, and the custom CSS
	# to public/flame.css. Startup copies data/flame.css over public/flame.css
	# (and saving copies it back), so the two must be different files.
	newtmpfiles "${FILESDIR}/${PN}.tmpfiles" "${PN}.conf"
	dosym -r "/var/lib/${PN}/data" "${app}/data"
	dosym -r "/var/lib/${PN}/public/flame.css" "${app}/public/flame.css"

	sed -e "s|@APPDIR@|${EPREFIX}${app}|g; s|@PV@|${PV}|g" "${FILESDIR}/${PN}.service" > "${T}/${PN}.service" || die
	systemd_dounit "${T}/${PN}.service"

	insinto /etc
	doins "${FILESDIR}/${PN}.conf"
	# May hold the edit-mode password; systemd reads it as root.
	fperms 0600 "/etc/${PN}.conf"

	einstalldocs
}

pkg_postinst() {
	tmpfiles_process "${PN}.conf"
}
