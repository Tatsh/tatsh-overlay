# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="DNS-over-HTTPS client and server (RFC 8484)"
HOMEPAGE="https://github.com/m13253/dns-over-https"
SRC_URI="https://github.com/m13253/dns-over-https/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.26.0"

src_compile() {
	ego build -o "${PN}" ./doh-client
}

src_install() {
	dobin "${PN}"
	einstalldocs
}
