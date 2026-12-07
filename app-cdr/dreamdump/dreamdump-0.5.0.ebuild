# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Dump Sega Dreamcast GD-ROMs with a standard optical drive"
HOMEPAGE="https://github.com/MoriGM/dreamdump"
SRC_URI="
	https://github.com/MoriGM/dreamdump/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz
"

LICENSE="MIT"
# Vendored Go modules.
LICENSE+=" BSD MIT-0"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.26.0"

src_compile() {
	ego build -o "${PN}" .
}

src_test() {
	ego test ./...
}

src_install() {
	dobin "${PN}"
	dodoc README.md DRIVES.csv
}
