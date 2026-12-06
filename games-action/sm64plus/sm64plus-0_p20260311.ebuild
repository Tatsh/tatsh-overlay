# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop toolchain-funcs wrapper xdg

DESCRIPTION="PC port of Super Mario 64 with quality-of-life and gameplay tweaks"
HOMEPAGE="https://github.com/MorsGames/sm64plus"
COMMIT="44fccee2fc4bd4768ae4eff1e5c47b21abe5d85d"
SRC_URI="fetch+https://github.com/MorsGames/${PN}/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz
	baserom.us.z64"
S="${WORKDIR}/${PN}-${COMMIT}"
LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="fetch bindist mirror"

RDEPEND="dev-libs/libusb:1
	media-libs/libsdl2
	media-libs/libglvnd[X]"
DEPEND="${RDEPEND}"

PATCHES=(
	"${FILESDIR}/${PN}-desktop-gl.patch"
	"${FILESDIR}/${PN}-skyconv-snprintf-overflow.patch"
)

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
	# Do not pass CC= on the command line: it would override the tools
	# Makefile's target-specific `armips: CC := $(CXX)`, linking the C++ armips
	# assembler with the C driver (missing libstdc++).
	emake \
		CXX="$(tc-getCXX)" \
		OPT_FLAGS="${CFLAGS}" \
		VERSION=us
}

src_install() {
	local -r exe=sm64.us
	find build '(' -iname '*.o' -o -iname '*.d' -o -iname '*.c' ')' -delete || die
	find build -type d -empty -delete || die
	rm -fR build/us_pc/{basepack.lst,endian-and-bitwidth,include,assets,level_rules.mk}
	mv "build/us_pc/${exe}" . || die
	insinto "/usr/share/${PN}"
	doins -r build/us_pc/*
	exeinto "/usr/share/${PN}"
	doexe "${exe}"
	make_wrapper "${PN}" "./${exe}" "/usr/share/${PN}"
	make_desktop_entry "${PN}" "Super Mario 64 Plus" applications-games
	einstalldocs
}
