# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

COMMIT="59bd1549507d645b98eb31ef2101a5e8c1202c8b"

DESCRIPTION="Multi-threaded network throughput benchmark compatible with Windows NTttcp"
HOMEPAGE="https://github.com/microsoft/ntttcp-for-linux"
SRC_URI="https://github.com/microsoft/ntttcp-for-linux/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/ntttcp-for-linux-${COMMIT}"
CMAKE_USE_DIR="${S}/src"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

PATCHES=( "${FILESDIR}/${PN}-cmake-minimum-version.patch" )

src_prepare() {
	cmake_src_prepare
	# Respect the user's optimisation level.
	sed -i 's/ -O2 / /' src/CMakeLists.txt || die
}

src_install() {
	cmake_src_install
	dodoc README.md
}
