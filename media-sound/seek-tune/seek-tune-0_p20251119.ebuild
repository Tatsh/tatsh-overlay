# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module systemd

COMMIT="a6507e8f1e4a3dce1053eb8ff4c57144d698966f"

DESCRIPTION="Song recognition server using a Shazam-style audio fingerprinting algorithm"
HOMEPAGE="https://github.com/cgzirim/seek-tune"
# The web client is built from the snapshot's client/ sources with
# REACT_APP_BACKEND_URL=/ and files/${PN}-local-ffmpeg-core.patch, bundling
# @ffmpeg/core so the browser does not fetch it from unpkg.com.
SRC_URI="https://github.com/cgzirim/${PN}/archive/${COMMIT}.tar.gz -> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-web.tar.xz"
S="${WORKDIR}/${PN}-${COMMIT}/server"

LICENSE="MIT"
# vendored modules; web client (React and friends, ffmpeg.wasm core)
LICENSE+=" Apache-2.0 BSD BSD-2 GPL-2+"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="dev-db/sqlite:3"
RDEPEND="${DEPEND}
	acct-group/seek-tune
	acct-user/seek-tune
	media-video/ffmpeg
	net-misc/yt-dlp
"
BDEPEND=">=dev-lang/go-1.23.0"

src_unpack() {
	go-module_src_unpack
	mv "${WORKDIR}/${P}/vendor" "${S}/vendor" || die
}

src_compile() {
	# Link the system SQLite instead of go-sqlite3's bundled amalgamation.
	ego build -tags libsqlite3 -o "${PN}" .
}

src_test() {
	ego test -tags libsqlite3 ./...
}

src_install() {
	dobin "${PN}"
	insinto /usr/share/"${PN}"
	doins -r "${WORKDIR}/${P}/client/build"
	mv "${ED}"/usr/share/"${PN}"/{build,static} || die

	# The server works relative to its current directory.
	keepdir /var/lib/"${PN}"/{db,songs,recordings,snippets,tmp}
	fowners -R "${PN}:${PN}" /var/lib/"${PN}"
	dosym -r /usr/share/"${PN}"/static /var/lib/"${PN}"/static

	insinto /etc/"${PN}"
	insopts -m0640
	doins "${FILESDIR}/${PN}.env"
	fowners "root:${PN}" /etc/"${PN}"/"${PN}".env

	newinitd "${FILESDIR}/${PN}.initd" "${PN}"
	systemd_dounit "${FILESDIR}/${PN}.service"
	dodoc ../README.md
}

pkg_postinst() {
	if [[ -z ${REPLACING_VERSIONS} ]]; then
		elog "The web UI is served on port 5000. Add songs as the ${PN} user from"
		elog "/var/lib/${PN}, e.g.:"
		elog "  cd /var/lib/${PN} && sudo -u ${PN} ${PN} save /path/to/music"
		elog "Spotify downloads need credentials in /etc/${PN}/${PN}.env."
	fi
}
