# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Analyze stripped Go binaries, recovering package and type information"
HOMEPAGE="https://github.com/goretk/redress"
SRC_URI="https://github.com/goretk/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="AGPL-3"

SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.26.4"

src_compile() {
	ego build -o "${PN}" .
}

src_install() {
	dobin "${PN}"
	einstalldocs
}
