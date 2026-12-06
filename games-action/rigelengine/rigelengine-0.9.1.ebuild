# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic

DESCRIPTION="Modern reimplementation of the Duke Nukem II game engine"
HOMEPAGE="https://github.com/lethal-guitar/RigelEngine"
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-full.tar.xz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	media-libs/libsdl2
	media-libs/sdl2-mixer
	virtual/opengl
"
DEPEND="${RDEPEND}"

PATCHES=( "${FILESDIR}/${PN}-gcc15-algorithm.patch" )

src_configure() {
	# GCC 15 dropped transitive <cstdint>; several C++ sources use std::uint*_t
	# without including it. Inject via C++ flags only so the bundled C sources
	# are unaffected.
	append-cxxflags -include cstdint
	local mycmakeargs=(
		-DWARNINGS_AS_ERRORS=OFF
		-DBUILD_TESTS=OFF
		-DBUILD_BENCHMARKS=OFF
	)
	cmake_src_configure
}
