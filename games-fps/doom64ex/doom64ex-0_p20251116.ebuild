# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

MY_COMMIT="e6170320a22973fa3aab05f499030bf6778ce602"

DESCRIPTION="Faithful port of Doom 64 to modern systems"
HOMEPAGE="https://github.com/svkaiser/Doom64EX"
SRC_URI="https://github.com/svkaiser/Doom64EX/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/Doom64EX-${MY_COMMIT}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

# FluidSynth is used through ENABLE_SYSTEM_FLUIDSYNTH; the bundled
# fluidsynth-lite submodule is absent from the archive.
DEPEND="
	media-libs/libpng:=
	media-libs/libsdl2
	media-libs/sdl2-net
	media-sound/fluidsynth:=
	virtual/opengl
	virtual/zlib
"
RDEPEND="${DEPEND}"

src_configure() {
	local mycmakeargs=(
		-DENABLE_GTK3=OFF
		-DENABLE_SYSTEM_FLUIDSYNTH=ON
		-DENABLE_TESTING=OFF
		-DVERSION_DEV=OFF
	)
	cmake_src_configure
}
