# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake desktop xdg

DESCRIPTION="Highly accurate clone of the classic ProTracker 2.3D Amiga tracker"
HOMEPAGE="https://16-bits.org/pt2.php https://github.com/8bitbubsy/pt2-clone"
SRC_URI="https://github.com/8bitbubsy/pt2-clone/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

# Bundled miniflac is 0BSD.
LICENSE="BSD 0BSD"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="media-libs/libsdl2[sound,video]"
RDEPEND="${DEPEND}"

PATCHES=( "${FILESDIR}/${PN}-qa-fixes.patch" )

src_prepare() {
	cmake_src_prepare
	# Respect the user's optimisation level.
	sed -i '/add_compile_options(-O3)/d' CMakeLists.txt || die
}

src_install() {
	cmake_src_install

	local res="release/other/Freedesktop.org Resources"
	newmenu "${res}/ProTracker 2 clone.desktop" pt2-clone.desktop
	doicon "${res}/ProTracker 2 clone.png"

	# A template for ~/.config/protracker/protracker.ini.
	docompress -x "/usr/share/doc/${PF}/protracker.ini"
	dodoc README.md release/{effects,help,keybindings}.txt release/other/protracker.ini
}
