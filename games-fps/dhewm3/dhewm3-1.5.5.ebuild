# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CMAKE_USE_DIR="${S}/neo"

inherit cmake

DESCRIPTION="Doom 3 GPL source port based on SDL"
HOMEPAGE="https://github.com/dhewm/dhewm3"
SRC_URI="https://github.com/dhewm/dhewm3/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

# curl is auto-detected (find_package(CURL QUIET)); depending on it
# unconditionally enables the optional server-download support.
DEPEND="
	media-libs/libsdl2
	media-libs/openal
	net-misc/curl
"
RDEPEND="${DEPEND}"

src_prepare() {
	# Respect user flags: upstream appends -Werror=dangling-reference, which
	# trips newer GCC on its own headers.
	sed -i -e 's/ -Werror=dangling-reference//' neo/CMakeLists.txt || die
	cmake_src_prepare
}
