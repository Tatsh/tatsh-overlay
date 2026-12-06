# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Open-source port of the classic game Prince of Persia using SDL2"
HOMEPAGE="https://github.com/NagyD/SDLPoP"
SRC_URI="https://github.com/NagyD/SDLPoP/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/SDLPoP-${PV}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libsdl2
	media-libs/sdl2-image
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

PATCHES=( "${FILESDIR}/${PN}-std-gnu99.patch" )

CMAKE_USE_DIR="${S}/src"

src_install() {
	insinto /usr/share/sdlpop
	doins -r "${S}"/data
	doins "${S}"/SDLPoP.ini
	exeinto /usr/share/sdlpop
	doexe "${S}"/prince
	# ponytail: wrapper runs the game from a writable per-user dir while the
	# read-only game data ships in /usr/share/sdlpop (found via SDL base path).
	cat > "${T}"/sdlpop <<-EOF || die
		#!/bin/sh
		d="\${XDG_DATA_HOME:-\${HOME}/.local/share}/sdlpop"
		mkdir -p "\${d}" || exit 1
		cd "\${d}" || exit 1
		exec /usr/share/sdlpop/prince "\$@"
	EOF
	dobin "${T}"/sdlpop
	einstalldocs
}
