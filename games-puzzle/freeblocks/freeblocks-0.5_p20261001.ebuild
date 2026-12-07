# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake xdg

COMMIT="ec356b404a0b983a2108a278b24271cab1801805"

DESCRIPTION="Puzzle game similar to Tetris Attack"
HOMEPAGE="https://github.com/dorkster/freeblocks"
SRC_URI="https://github.com/dorkster/freeblocks/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${COMMIT}"

# Code GPL-3+; graphics and music CC-BY-3.0/CC0-1.0; Alegreya font OFL-1.1.
LICENSE="GPL-3+ CC-BY-3.0 CC0-1.0 OFL-1.1"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libsdl2[video]
	media-libs/sdl2-image[png]
	media-libs/sdl2-mixer[vorbis]
	media-libs/sdl2-ttf
"
RDEPEND="${DEPEND}"

src_configure() {
	local mycmakeargs=( -DDATADIR=share/freeblocks )
	cmake_src_configure
}

src_install() {
	cmake_src_install
	dodoc README.md
}
