# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop toolchain-funcs wrapper xdg

DESCRIPTION="PC port of Super Mario 64 with widescreen, analog camera and more"
HOMEPAGE="https://github.com/sm64pc/sm64ex"
COMMIT="d7ca2c04364a6dd0dac58b47151e04e26887e6f0"
SRC_URI="fetch+https://github.com/sm64pc/${PN}/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz
	baserom.us.z64"
S="${WORKDIR}/${PN}-${COMMIT}"
LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="fetch bindist mirror"

RDEPEND="media-libs/libsdl2
	media-libs/libglvnd[X]"
DEPEND="${RDEPEND}"

pkg_nofetch() {
	einfo "Place a copy of your North American (US) Super Mario 64 ROM in your"
	einfo "DISTDIR directory and name it baserom.us.z64. It must be in Z64 format."
}

src_prepare() {
	default
	cp "${DISTDIR}/baserom.us.z64" baserom.us.z64 || die
}

src_compile() {
	# extract_assets.py (invoked by the Makefile) needs the ROM in place; the
	# Makefile hardcodes -O2, so OPT_FLAGS is overridden to honor user CFLAGS.
	emake \
		CC="$(tc-getCC)" \
		CXX="$(tc-getCXX)" \
		OPT_FLAGS="${CFLAGS}" \
		VERSION=us
}

src_install() {
	local -r exe=sm64.us.f3dex2e
	find build '(' -iname '*.o' -o -iname '*.d' -o -iname '*.c' ')' -delete || die
	find build -type d -empty -delete || die
	rm -fR build/us_pc/{basepack.lst,endian-and-bitwidth,include,assets}
	mv "build/us_pc/${exe}" . || die
	insinto "/usr/share/${PN}"
	doins -r build/us_pc/*
	exeinto "/usr/share/${PN}"
	doexe "${exe}"
	make_wrapper "${PN}" "./${exe}" "/usr/share/${PN}"
	make_desktop_entry "${PN}" "Super Mario 64 EX" applications-games
	einstalldocs
}
