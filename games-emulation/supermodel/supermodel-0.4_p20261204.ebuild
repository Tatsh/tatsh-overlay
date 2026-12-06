# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

MY_TAG="v0.4-20261204-git-7c490b3"

DESCRIPTION="Sega Model 3 arcade emulator"
HOMEPAGE="https://github.com/trzy/Supermodel"
SRC_URI="https://github.com/trzy/Supermodel/archive/refs/tags/${MY_TAG}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/Supermodel-${MY_TAG#v}"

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
	dobin bin/supermodel
}
