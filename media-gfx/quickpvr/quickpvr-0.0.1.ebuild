# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake xdg

DESCRIPTION="Converter and Qt/KDE plugins for PowerVR and Sega Dreamcast PVR textures"
HOMEPAGE="https://github.com/Tatsh/quickpvr"
SRC_URI="https://github.com/Tatsh/quickpvr/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="BSD ZLIB"
SLOT="0"
KEYWORDS="~amd64"
IUSE="gui kde test"
REQUIRED_USE="kde? ( gui )"
RESTRICT="!test? ( test )"

BDEPEND="kde? ( kde-frameworks/extra-cmake-modules:0 )"
DEPEND="dev-cpp/argparse
	dev-libs/spdlog:=
	dev-libs/stb
	gui? ( dev-qt/qtbase:6[gui] )
	kde? (
		kde-frameworks/kcoreaddons:6
		kde-frameworks/kfilemetadata:6
		kde-frameworks/kio:6
	)"
RDEPEND="dev-libs/spdlog:=
	gui? ( dev-qt/qtbase:6[gui] )
	kde? (
		kde-frameworks/kcoreaddons:6
		kde-frameworks/kfilemetadata:6
		kde-frameworks/kio:6
	)"

src_configure() {
	local mycmakeargs=(
		-DFETCHCONTENT_FULLY_DISCONNECTED=ON
		-DFETCHCONTENT_TRY_FIND_PACKAGE_MODE=ALWAYS
		-DBUILD_TESTING="$(usex test)"
		-DQUICKPVR_BUILD_KDE_METADATA="$(usex kde)"
		-DQUICKPVR_BUILD_KDE_THUMBNAILER="$(usex kde)"
		-DQUICKPVR_BUILD_QT_PLUGIN="$(usex gui)"
	)
	cmake_src_configure
}
