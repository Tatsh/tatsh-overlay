# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# The bundled libmpeg2 ExternalProject declares no BUILD_BYPRODUCTS, so Ninja
# cannot resolve its libmpeg2.a; the Makefile generator orders it correctly.
CMAKE_MAKEFILE_GENERATOR="emake"

inherit cmake

DESCRIPTION="Multiple arcade laserdisc game emulator (Daphne/Singe fork)"
HOMEPAGE="https://github.com/DirtBagXon/hypseus-singe"
SRC_URI="https://github.com/DirtBagXon/hypseus-singe/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${P}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-libs/libzip
	media-libs/libogg
	media-libs/libsdl3
	media-libs/libvorbis
	media-libs/sdl3-image
	media-libs/sdl3-mixer
	media-libs/sdl3-ttf
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

CMAKE_USE_DIR="${S}/src"

src_configure() {
	# The internal libs (game, io, singeproxy, ldp-out, ...) have circular
	# dependencies, which modern CMake rejects for SHARED libraries; build them
	# static so the cycle is allowed and the binary is self-contained.
	local mycmakeargs=( -DBUILD_SHARED_LIBS=OFF )
	cmake_src_configure
}

src_install() {
	dobin "${BUILD_DIR}"/hypseus
	insinto /usr/share/hypseus
	doins -r "${S}"/fonts "${S}"/midi "${S}"/pics "${S}"/roms "${S}"/sound
	# ponytail: data ships in /usr/share/hypseus; launch with
	# `hypseus <game> -homedir /usr/share/hypseus ...` per upstream docs.
	einstalldocs
}
