# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Composable all-in-one mail server"
HOMEPAGE="https://github.com/foxcpp/maddy"
SRC_URI="https://github.com/foxcpp/maddy/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.26.0"

src_compile() {
	ego build -o "${PN}" ./cmd/maddy
}

src_install() {
	dobin "${PN}"
	einstalldocs
}
