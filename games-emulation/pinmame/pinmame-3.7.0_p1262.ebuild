# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic

# Upstream tags are `git describe` form v<base>-<count>-<hash>; map to
# <base>_p<count> with the resolved commit.
COMMIT="22e78fd5d1a800ca4e12eb5caccbc47fc257d6b3"

DESCRIPTION="Pinball Multiple Arcade Machine Emulator (MAME derivative)"
HOMEPAGE="https://github.com/vpinball/pinmame"
SRC_URI="https://github.com/vpinball/pinmame/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${COMMIT}"

# Inherited old-MAME non-commercial license plus BSD-3 for newer files.
LICENSE="XMAME BSD"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libsdl3
	virtual/zlib
"
RDEPEND="${DEPEND}"

src_prepare() {
	# Upstream dropped the SDL 1.2 makefile; the SDL3 port is the command line build now.
	cp cmake/sdl3pinmame/CMakeLists.txt CMakeLists.txt || die
	# Respect the user's flags: no forced link-time optimisation.
	sed -i '/CMAKE_INTERPROCEDURAL_OPTIMIZATION_[A-Z]* TRUE/d' CMakeLists.txt || die
	cmake_src_prepare
}

src_configure() {
	# Pre-C99 tentative definitions in the MAME-derived tree.
	append-flags -fcommon
	local mycmakeargs=(
		-DARCH=x64
		-DPLATFORM=linux
		-DSDL3PINMAME_SYSTEM_SDL=ON
	)
	cmake_src_configure
}

src_install() {
	newbin "${BUILD_DIR}/sdl3pinmame" pinmame
	einstalldocs
}
