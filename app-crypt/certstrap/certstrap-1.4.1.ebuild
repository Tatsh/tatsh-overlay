# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Tools to bootstrap CAs, create certificates and sign certificate requests"
HOMEPAGE="https://github.com/square/certstrap"
SRC_URI="https://github.com/square/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="Apache-2.0"

SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.27.3"

src_compile() {
	ego build -o "${PN}" .
}

src_install() {
	dobin "${PN}"
	einstalldocs
}
