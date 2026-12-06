# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake xdg

MY_TAG="A${PV#0_alpha}"

DESCRIPTION="UEFI firmware image viewer and editor"
HOMEPAGE="https://github.com/LongSoft/UEFITool"
SRC_URI="https://github.com/LongSoft/UEFITool/archive/refs/tags/${MY_TAG}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/UEFITool-${MY_TAG}"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="~amd64"

# Builds UEFIExtract and UEFIFind (CLI) plus the UEFITool Qt6 GUI.
DEPEND="dev-qt/qtbase:6[gui,widgets]"
RDEPEND="${DEPEND}"

src_install() {
	cmake_src_install
	# Upstream installs the GUI binary only inside a macOS bundle; install it
	# by hand on Linux (the CLI tools are installed by the CMake rules).
	dobin "${BUILD_DIR}/UEFITool/uefitool"
}
