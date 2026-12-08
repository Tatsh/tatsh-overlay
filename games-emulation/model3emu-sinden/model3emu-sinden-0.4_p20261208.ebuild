# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

MY_COMMIT="b26709a2674497d0fa8d39ac6bf50c0b158f31be"

DESCRIPTION="Supermodel fork with Sinden lightgun and ManyMouse support"
HOMEPAGE="https://github.com/DirtBagXon/model3emu-code-sinden"
SRC_URI="https://github.com/DirtBagXon/model3emu-code-sinden/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/model3emu-code-sinden-${MY_COMMIT}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/glu
	media-libs/libglvnd
	media-libs/libsdl2
	media-libs/sdl2-net
	virtual/zlib
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_compile() {
	mkdir -p obj bin || die
	emake -f Makefiles/Makefile.UNIX CC="$(tc-getCC)" CXX="$(tc-getCXX)" LD="$(tc-getCC)"
}

src_install() {
	newbin bin/supermodel supermodel-sinden
}
