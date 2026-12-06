# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Download tracks and metadata from Beatport"
HOMEPAGE="https://github.com/unspok3n/beatportdl"
SRC_URI="https://github.com/unspok3n/beatportdl/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.22.5"

src_compile() {
	ego build -o "${PN}" ./cmd/"${PN}"
}

src_install() {
	dobin "${PN}"
	einstalldocs
}
