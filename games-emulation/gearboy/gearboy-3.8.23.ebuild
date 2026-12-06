# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="Game Boy / Game Boy Color emulator"
HOMEPAGE="https://github.com/drhelius/Gearboy"
SRC_URI="https://github.com/drhelius/Gearboy/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/Gearboy-${PV}/platforms/linux"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libglvnd
	media-libs/libsdl3
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_compile() {
	emake CXX="$(tc-getCXX)" CC="$(tc-getCC)"
}

src_install() {
	dobin gearboy
}
