# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop toolchain-funcs wrapper xdg

DESCRIPTION="Online multiplayer PC port of Super Mario 64 with Lua modding"
HOMEPAGE="https://github.com/coop-deluxe/sm64coopdx"
SRC_URI="fetch+https://github.com/coop-deluxe/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	baserom.us.z64"
LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="fetch bindist mirror"

RDEPEND="media-libs/libsdl2
	media-libs/libglvnd[X]
	net-misc/curl
	virtual/zlib"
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
	# DISCORD_SDK=0 avoids linking the bundled proprietary Discord Game SDK
	# blob. extract_assets.py (invoked by the Makefile) needs the ROM in place;
	# OPT_FLAGS is overridden to honor user CFLAGS instead of the hardcoded -O2.
	emake \
		CC="$(tc-getCC)" \
		CXX="$(tc-getCXX)" \
		DISCORD_SDK=0 \
		OPT_FLAGS="${CFLAGS}" \
		VERSION=us
}

src_install() {
	local -r exe=sm64coopdx
	find build '(' -iname '*.o' -o -iname '*.d' ')' -delete || die
	find build -type d -empty -delete || die
	mv "build/us_pc/${exe}" . || die
	insinto "/usr/share/${PN}"
	doins -r build/us_pc/*
	exeinto "/usr/share/${PN}"
	doexe "${exe}"
	make_wrapper "${PN}" "./${exe}" "/usr/share/${PN}"
	make_desktop_entry "${PN}" "Super Mario 64 Coop Deluxe" applications-games
	einstalldocs
}
