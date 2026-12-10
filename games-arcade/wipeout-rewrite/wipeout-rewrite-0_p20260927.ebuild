# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake desktop

MY_COMMIT="b425ecb3b3250e4fdcb4462b72c3fb9679a1eb59"

DESCRIPTION="Re-implementation of the 1995 PSX game wipEout"
HOMEPAGE="https://github.com/phoboslab/wipeout-rewrite"
SRC_URI="https://github.com/phoboslab/${PN}/archive/${MY_COMMIT}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${MY_COMMIT}"

# Upstream grants no licence and forbids commercial use. The code may derive from the leaked PC
# source.
LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist mirror"

RDEPEND="media-libs/glew:=
	media-libs/libglvnd
	media-libs/libsdl2[joystick,opengl,sound,video]"
DEPEND="${RDEPEND}"

PATCHES=( "${FILESDIR}/${PN}-xdg-data-path.patch" )

src_configure() {
	local mycmakeargs=(
		-DPLATFORM=SDL2
		-DRENDERER=GL
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	make_desktop_entry wipeout wipEout
	einstalldocs
}

pkg_postinst() {
	ewarn "LEGAL NOTICE: ${PN} has no licence and may be derived from the leaked source"
	ewarn "code of the PC version of wipEout. It is for private, personal use only."
	ewarn "Do NOT distribute the compiled binary (or binary packages of it) and do NOT use it"
	ewarn "for any commercial purpose, including hosting it on a site that shows advertising."
	ewarn "Doing so may expose you to legal liability with Sony Interactive Entertainment /"
	ewarn "PlayStation Studios, the copyright holders of wipEout."
	elog
	elog "Game data is not included. Copy the PSX NTSC data (plus the menu models from the PC"
	elog "version) into ~/.local/share/${PN}/wipeout/ (or \$XDG_DATA_HOME/${PN}/wipeout/ if"
	elog "XDG_DATA_HOME is set), as described in the README."
	elog "Optional music must be in QOA format; the intro video must be MPEG-1."
}
