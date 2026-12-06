# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Portable Executable and ELF parsing library in C++"
HOMEPAGE="https://github.com/hasherezade/bearparser"
SRC_URI="https://github.com/hasherezade/bearparser/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="~amd64"

src_configure() {
	# Core library and commander are plain C++; the optional Qt GUI is off by
	# default (USE_QT4/USE_QT5 both OFF), so no system deps are required.
	local mycmakeargs=(
		-DCMD_BUILD_TESTING=OFF
	)
	cmake_src_configure
}
