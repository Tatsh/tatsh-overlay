# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit fcaps go-module systemd

DESCRIPTION="Icecast-compatible streaming server with a web UI, relays and WebRTC"
HOMEPAGE="https://github.com/DatanoiseTV/tinyice"
SRC_URI="https://github.com/DatanoiseTV/${PN}/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="acct-group/tinyice
	acct-user/tinyice"
BDEPEND=">=dev-lang/go-1.26.0"

FILECAPS=( cap_net_bind_service usr/bin/tinyice )

src_compile() {
	ego build -ldflags "-X main.Version=${PV}" -o "${PN}" .
}

src_test() {
	ego test ./...
}

src_install() {
	dobin "${PN}"
	einstalldocs
	dodoc API.md ARCHITECTURE.md DEVELOPERS.md MOBILE_CLIENT.md PERFORMANCE.md SECURITY.md
	keepdir /etc/"${PN}" /var/lib/"${PN}"
	fowners "${PN}:${PN}" /etc/"${PN}" /var/lib/"${PN}"
	fperms 0750 /etc/"${PN}" /var/lib/"${PN}"
	newinitd "${FILESDIR}/${PN}.initd" "${PN}"
	systemd_dounit packaging/"${PN}".service
}

pkg_postinst() {
	fcaps_pkg_postinst
	if [[ -z ${REPLACING_VERSIONS} ]]; then
		elog "On first start TinyIce writes /etc/${PN}/${PN}.json with a generated admin"
		elog "password and prints the password to its log. The web UI listens on port 8000."
	fi
}
