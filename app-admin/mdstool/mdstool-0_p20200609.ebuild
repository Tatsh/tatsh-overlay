# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

SHA="bdcc1a78cd8246719282befa7d3af8e7a2f1cb89"

DESCRIPTION="Checks whether the system is affected by MDS (RIDL, Fallout) and related attacks"
HOMEPAGE="https://mdsattacks.com/ https://github.com/vusec/ridl"
SRC_URI="https://github.com/vusec/ridl/archive/${SHA}.tar.gz -> ridl-${SHA}.gh.tar.gz"
S="${WORKDIR}/ridl-${SHA}/tool"

LICENSE="MPL-2.0"
SLOT="0"
KEYWORDS="~amd64"

src_prepare() {
	# CMake 4 removed compatibility with versions before 3.5.
	sed -e 's/cmake_minimum_required(VERSION 2.8)/cmake_minimum_required(VERSION 3.10)/' \
		-i CMakeLists.txt || die
	cmake_src_prepare
}

src_configure() {
	# Only the command line tool: the GUI needs the nuklear and stb submodules.
	local mycmakeargs=(
		-DCMAKE_DISABLE_FIND_PACKAGE_X11=ON
	)
	cmake_src_configure
}

src_install() {
	dobin "${BUILD_DIR}/mdstool-cli"
	dodoc README.md
}
