# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Portable Executable parsing library with the bearcommander CLI"
HOMEPAGE="https://github.com/hasherezade/bearparser"
SRC_URI="https://github.com/hasherezade/bearparser/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="~amd64"

# The parser uses Qt Core (QString etc.); upstream defaults to Qt6.
DEPEND="dev-qt/qtbase:6"
RDEPEND="${DEPEND}"

src_configure() {
	# Build against Qt6 (the find_package default); CMD_BUILD_TESTING adds
	# tests that run the binary, which are not needed here.
	local mycmakeargs=(
		-DCMD_BUILD_TESTING=OFF
		-DUSE_QT4=OFF
		-DUSE_QT5=OFF
	)
	cmake_src_configure
}

src_install() {
	# Upstream installs the CLI straight into the prefix root and never installs
	# the static parser library, so place the binary by hand.
	dobin "${BUILD_DIR}"/commander/bearcommander
	einstalldocs
}
