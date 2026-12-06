# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit flag-o-matic toolchain-funcs

# Upstream tags are `git describe` form v<base>-<count>-<hash>; map to
# <base>_p<count> with the resolved commit.
COMMIT="6589fc5734853e00c0412d415f4e29af2dc475af"

DESCRIPTION="Pinball Multiple Arcade Machine Emulator (MAME derivative)"
HOMEPAGE="https://github.com/vpinball/pinmame"
SRC_URI="https://github.com/vpinball/pinmame/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${COMMIT}"

# Inherited old-MAME non-commercial license plus BSD-3 for newer files.
LICENSE="XMAME BSD"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/alsa-lib
	media-libs/libsdl
	virtual/zlib
	x11-libs/libX11
	x11-libs/libXext
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_compile() {
	# The MAME-derived tree hardcodes -fomit-frame-pointer and an old X11R6
	# path; keep -fcommon for its pre-C99 tentative definitions.
	append-flags -fcommon
	emake -f makefile.unixsdl \
		CC="$(tc-getCC)" \
		CPP="$(tc-getCXX)" \
		LD="$(tc-getCXX)" \
		PREFIX="${EPREFIX}/usr" \
		SDL_CONFIG="${ESYSROOT}/usr/bin/sdl-config"
}

src_install() {
	newbin xpinmame.sdl pinmame
	einstalldocs
}
