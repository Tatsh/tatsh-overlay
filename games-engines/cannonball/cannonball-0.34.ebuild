# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CMAKE_USE_DIR="${S}/cmake"

inherit cmake flag-o-matic

DESCRIPTION="Enhanced C++ engine for Sega's OutRun"
HOMEPAGE="https://github.com/djyt/cannonball"
SRC_URI="https://github.com/djyt/cannonball/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

# Upstream's own non-commercial redistribution license (docs/license.txt).
LICENSE="Cannonball"
SLOT="0"
KEYWORDS="~amd64"
# Non-commercial license forbids redistribution of built binaries by mirrors.
RESTRICT="bindist mirror"

DEPEND="
	dev-libs/boost
	media-libs/libglvnd
	media-libs/libsdl2
"
RDEPEND="${DEPEND}"

src_configure() {
	# GCC 15+ no longer transitively includes <cstdint>; the code uses
	# std::int16_t etc. without including it.
	append-cxxflags -include cstdint

	# The build selects its platform config file via -DTARGET; linux.cmake
	# uses system OpenGL and leaves SDL2 to be found system-wide.
	local mycmakeargs=(
		-DTARGET=linux.cmake
	)
	cmake_src_configure
}

src_install() {
	# Upstream CMake defines no install() rule; it only copies the runtime
	# data next to the binary via configure_file.
	dobin "${BUILD_DIR}/cannonball"
	insinto /usr/share/cannonball
	doins "${BUILD_DIR}/config.xml"
	doins -r "${BUILD_DIR}/res"
	einstalldocs
}
