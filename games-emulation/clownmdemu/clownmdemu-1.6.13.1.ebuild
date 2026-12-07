# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake xdg

DESCRIPTION="Sega Mega Drive, Mega CD and 32X emulator (clownmdemu frontend)"
HOMEPAGE="https://clownacy.wordpress.com/ https://github.com/Clownacy/clownmdemu-frontend"
# The tag archive lacks the nested submodules (the emulator core, CD and CHD
# readers, Dear ImGui and helpers); the bundled SDL is left out.
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-full.tar.xz"

LICENSE="AGPL-3+ BSD MIT OFL-1.1"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-libs/libfmt:=
	media-libs/libsdl3
	virtual/minizip:=
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_prepare() {
	# Unused examples and tests that declare CMake < 3.5.
	rm -r libraries/imgui/examples libraries/function2/test || die
	cmake_src_prepare
}
