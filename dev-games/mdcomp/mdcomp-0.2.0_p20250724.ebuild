# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic

COMMIT="72c6df405a75d322c5b3722da46c3abb864d3793"

DESCRIPTION="Assorted compression formats for the Sega Mega Drive"
HOMEPAGE="https://github.com/flamewing/mdcomp"
SRC_URI="https://github.com/flamewing/mdcomp/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${COMMIT}"

LICENSE="LGPL-3"
SLOT="0"
KEYWORDS="~amd64"

PATCHES=( "${FILESDIR}/mdcomp-0.2.0_p20211206-install-libdir.patch" )

DEPEND="dev-libs/boost"
RDEPEND="${DEPEND}"

src_configure() {
	# GCC 15+ no longer transitively includes <cstdint> (uint8_t etc.).
	append-cxxflags -include cstdint

	local mycmakeargs=(
		-DWARNINGS_ARE_ERRORS=OFF
	)
	cmake_src_configure
}
