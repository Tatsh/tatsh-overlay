# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

MY_PN="CLK"
MY_TAG="${PV:3:4}-${PV:7:2}-${PV:9:2}"

DESCRIPTION="Multi-system 8/16-bit emulator focused on cycle accuracy"
HOMEPAGE="https://github.com/TomHarte/CLK"
SRC_URI="https://github.com/TomHarte/CLK/archive/refs/tags/${MY_TAG}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_PN}-${MY_TAG}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libsdl2
	virtual/opengl
	virtual/zlib
"
RDEPEND="${DEPEND}"

PATCHES=( "${FILESDIR}/${PN}-sdl-unistd.patch" )

src_configure() {
	local mycmakeargs=(
		-DCLK_UI=SDL
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	# The system ROMs go into /usr/share/CLK/<system>/; each readme lists the
	# expected file names.
	local readme
	while IFS= read -r -d '' readme; do
		insinto "/usr/share/CLK/$(dirname "${readme#ROMImages/}")"
		doins "${readme}"
	done < <(find ROMImages -name '*.txt' -print0 || die)
}

pkg_postinst() {
	elog "System ROMs are not included. Copy them into ${EROOT}/usr/share/CLK/<system>/"
	elog "(see the readme.txt there) or pass --rompath to clksignal."
}
