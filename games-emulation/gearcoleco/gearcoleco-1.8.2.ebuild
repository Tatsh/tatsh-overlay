# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="ColecoVision emulator"
HOMEPAGE="https://github.com/drhelius/Gearcoleco"
SRC_URI="https://github.com/drhelius/Gearcoleco/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/Gearcoleco-${PV}/platforms/linux"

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
	dobin gearcoleco
}
