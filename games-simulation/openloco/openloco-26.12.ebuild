# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake xdg

OBJECTS_PV="0.1.13"
SFL_PV="2.2.0"

DESCRIPTION="Open source reimplementation of Chris Sawyer's Locomotion (game data required)"
HOMEPAGE="https://openloco.io/ https://github.com/OpenLoco/OpenLoco"
SRC_URI="
	https://github.com/OpenLoco/OpenLoco/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/OpenLoco/OpenGraphics/releases/download/v${OBJECTS_PV}/objects.zip
		-> ${PN}-objects-${OBJECTS_PV}.zip
	https://github.com/slavenf/sfl-library/archive/refs/tags/${SFL_PV}.tar.gz
		-> sfl-library-${SFL_PV}.tar.gz
"
S="${WORKDIR}/OpenLoco-${PV}"

# The OpenGraphics objects are CC-BY-NC-SA-4.0 (non-commercial); sfl is zlib.
LICENSE="MIT CC-BY-NC-SA-4.0 ZLIB"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist"

DEPEND="
	dev-cpp/yaml-cpp:=
	dev-libs/libfmt:=
	media-libs/libpng:=
	media-libs/libsdl3
	media-libs/openal
	virtual/zlib:=
"
RDEPEND="${DEPEND}"
BDEPEND="app-arch/unzip"

src_unpack() {
	unpack "${P}.gh.tar.gz" "sfl-library-${SFL_PV}.tar.gz"
	mkdir "${WORKDIR}/objects" || die
	cd "${WORKDIR}/objects" || die
	unpack "${PN}-objects-${OBJECTS_PV}.zip"
}

src_configure() {
	local mycmakeargs=(
		-DOPENLOCO_USE_VCPKG=OFF
		-DOPENLOCO_BUILD_TESTS=OFF
		# No -Werror.
		-DSTRICT=OFF
		# Instead of the FetchContent downloads.
		-DFETCHCONTENT_FULLY_DISCONNECTED=ON
		-DFETCHCONTENT_SOURCE_DIR_OPENLOCO_OBJECTS="${WORKDIR}/objects"
		-DFETCHCONTENT_SOURCE_DIR_SFL="${WORKDIR}/sfl-library-${SFL_PV}"
	)
	cmake_src_configure
}

pkg_postinst() {
	xdg_pkg_postinst
	elog "OpenLoco needs the data of an original Locomotion installation; it asks"
	elog "for its location on first start."
}
