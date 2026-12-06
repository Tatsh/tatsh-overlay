# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="FinalBurn Neo arcade and console emulator (SDL2 frontend)"
HOMEPAGE="https://github.com/finalburnneo/FBNeo"
SRC_URI="https://github.com/finalburnneo/FBNeo/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/FBNeo-${PV}"

# zlib, libpng, lib7z are bundled in-tree (upstream standard).
LICENSE="FBNeo"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libsdl2
	media-libs/sdl2-image
	virtual/opengl
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_compile() {
	# Build via the top-level makefile's sdl2 target: it re-invokes
	# makefile.sdl2 as a sub-make (MAKELEVEL 1), where the real C++ compile
	# rules live. Running makefile.sdl2 directly misses them.
	emake sdl2 \
		CC="$(tc-getCC)" CXX="$(tc-getCXX)" LD="$(tc-getCXX)"
}

src_install() {
	dobin fbneo
	dodoc README.md README-SDL.md whatsnew.html
}
