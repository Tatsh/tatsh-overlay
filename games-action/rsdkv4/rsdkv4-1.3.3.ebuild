# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Decompilation of Sonic 1 and Sonic 2 (2013) Retro Engine (RSDKv4)"
HOMEPAGE="https://github.com/RSDKModding/RSDKv4-Decompilation"
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-full.tar.xz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="RSDK-DECOMP-2"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist"

RDEPEND="
	media-libs/glew:=
	media-libs/libogg
	media-libs/libsdl2
	media-libs/libvorbis
"
DEPEND="${RDEPEND}"
BDEPEND="virtual/pkgconfig"

src_configure() {
	local mycmakeargs=(
		# Required by the license: ship with Plus DLC disabled by default.
		-DRETRO_DISABLE_PLUS=ON
		-DRETRO_SDL_VERSION=2
		-DRETRO_USE_HW_RENDER=ON
	)
	cmake_src_configure
}

src_install() {
	dobin "${BUILD_DIR}/RSDKv4"
	einstalldocs
}
