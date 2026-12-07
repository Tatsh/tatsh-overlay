# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="C++ library for reading and writing MP4, MP3, FLAC, Ogg and Matroska tags"
HOMEPAGE="https://github.com/Martchus/tagparser"
SRC_URI="https://github.com/Martchus/tagparser/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="GPL-2+"
SLOT="0/${PV}"
KEYWORDS="~amd64"
# The tests need the separate tagparser-testfiles media collection.
RESTRICT="test"

DEPEND="
	>=dev-cpp/cpp-utilities-5.21.0:=
	virtual/zlib:=
"
RDEPEND="${DEPEND}"

src_configure() {
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=ON
		-DEXCLUDE_TESTS_FROM_ALL=ON
	)
	cmake_src_configure
}
