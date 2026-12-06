# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Generate Sega Genesis/Mega Drive sprite collision masks"
HOMEPAGE="https://github.com/trhodeos/makemask"
SRC_URI="https://github.com/trhodeos/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

src_compile() {
	ego build -o "${PN}" .
}

src_install() {
	dobin "${PN}"
	einstalldocs
}
