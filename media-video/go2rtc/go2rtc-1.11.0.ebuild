# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module optfeature systemd

DESCRIPTION="Camera streaming application and low-latency media gateway"
HOMEPAGE="https://go2rtc.org/ https://github.com/AlexxIT/go2rtc"
SRC_URI="
	https://github.com/AlexxIT/go2rtc/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz
"

LICENSE="MIT Apache-2.0 BSD ISC"
SLOT="0"
KEYWORDS="~amd64"

# The accounts must exist at install time for fowners.
DEPEND="
	acct-group/go2rtc
	acct-user/go2rtc
"
RDEPEND="${DEPEND}"
BDEPEND=">=dev-lang/go-1.26.0"

src_compile() {
	ego build -trimpath -o "${PN}" .
}

src_test() {
	ego test ./... -timeout 60s
}

src_install() {
	dobin "${PN}"
	dodoc README.md

	insinto /etc/go2rtc
	doins "${FILESDIR}/${PN}.yaml"
	# The web UI edits this file in place; it holds camera credentials.
	fowners go2rtc:go2rtc "/etc/go2rtc/${PN}.yaml"
	fperms 0640 "/etc/go2rtc/${PN}.yaml"

	newinitd "${FILESDIR}/${PN}.initd" "${PN}"
	newconfd "${FILESDIR}/${PN}.confd" "${PN}"
	systemd_dounit "${FILESDIR}/${PN}.service"
}

pkg_postinst() {
	elog "The web UI and API listen on http://localhost:1984/ (RTSP on 8554, WebRTC on 8555)."
	elog "Configure streams in ${EROOT}/etc/go2rtc/go2rtc.yaml or from the web UI."
	optfeature "ffmpeg: sources, transcoding and hardware acceleration" media-video/ffmpeg
}
