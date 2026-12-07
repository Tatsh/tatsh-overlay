# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake xdg

DESCRIPTION="Tag editor for MP4, MP3, FLAC, Ogg and Matroska files with Qt GUI and CLI"
HOMEPAGE="https://github.com/Martchus/tageditor"
SRC_URI="https://github.com/Martchus/tageditor/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="GPL-2+"
SLOT="0"
KEYWORDS="~amd64"
IUSE="webengine"

DEPEND="
	>=dev-cpp/cpp-utilities-5.23.0:=
	dev-qt/qtbase:6[gui,widgets]
	dev-qt/qtdeclarative:6
	>=gui-libs/qtutilities-6.12.0[qt6(+)]
	>=media-libs/tagparser-12.5.0:=
	webengine? ( dev-qt/qtwebengine:6[widgets] )
"
RDEPEND="${DEPEND}"
BDEPEND="dev-qt/qttools:6[linguist]"

src_configure() {
	local mycmakeargs=(
		-DCONFIGURATION_PACKAGE_SUFFIX_QTUTILITIES=-qt6
		-DQT_PACKAGE_PREFIX=Qt6
		-DEXCLUDE_TESTS_FROM_ALL=ON
		# The file renaming scripts run on the QML JavaScript engine.
		-DJS_PROVIDER=qml
		"-DWEBVIEW_PROVIDER=$(usex webengine webengine none)"
	)
	cmake_src_configure
}
