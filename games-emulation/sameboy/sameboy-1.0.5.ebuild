# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="Game Boy and Game Boy Color emulator written in C"
HOMEPAGE="https://sameboy.github.io https://github.com/LIJI32/SameBoy"
SRC_URI="https://github.com/LIJI32/SameBoy/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/SameBoy-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="media-libs/libsdl2"
RDEPEND="${DEPEND}"
# rgbds assembles the bundled boot ROMs at build time.
BDEPEND="
	dev-util/rgbds
	virtual/pkgconfig
"

src_compile() {
	# PREFIX is baked into the binary as the data-dir search path, so it must
	# match the install prefix. Build only the SDL frontend (the xdg-thumbnailer
	# target, pulled in by 'make install', fails to link its core deps).
	emake CONF=release CC="$(tc-getCC)" PREFIX="${EPREFIX}/usr" sdl
}

src_install() {
	dobin build/bin/SDL/sameboy

	insinto "/usr/share/${PN}"
	doins build/bin/SDL/*_boot.bin
	doins build/bin/SDL/registers.sym build/bin/SDL/background.bmp
	doins -r build/bin/SDL/Shaders build/bin/SDL/Palettes

	einstalldocs
}
