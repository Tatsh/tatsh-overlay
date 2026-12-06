# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Descent 3 source port (requires original game data to play)"
HOMEPAGE="https://github.com/DescentDevelopers/Descent3"
SRC_URI="https://github.com/DescentDevelopers/Descent3/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/Descent3-${PV}"

LICENSE="GPL-3 BSD ISC public-domain"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=">=media-libs/libsdl2-2.30.3
	virtual/zlib"
DEPEND="${RDEPEND}"

src_configure() {
	local mycmakeargs=(
		-DBUILD_EDITOR=OFF
		-DBUILD_TESTING=OFF
		-DENABLE_LOGGER=OFF
		-DFORCE_PORTABLE_INSTALL=OFF
	)
	cmake_src_configure
}
