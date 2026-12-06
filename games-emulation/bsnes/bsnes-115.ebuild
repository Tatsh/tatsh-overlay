# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop toolchain-funcs xdg

DESCRIPTION="Accuracy-focused Super Nintendo (SNES) emulator"
HOMEPAGE="https://github.com/bsnes-emu/bsnes"
SRC_URI="https://github.com/bsnes-emu/bsnes/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/alsa-lib
	media-libs/libao
	media-libs/libglvnd
	media-libs/libpulse
	media-libs/libsdl2
	media-libs/openal
	virtual/libudev
	x11-libs/gtk+:3
	x11-libs/gtksourceview:3.0
	x11-libs/libX11
	x11-libs/libXext
	x11-libs/libXrandr
	x11-libs/libXv
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

PATCHES=( "${FILESDIR}/${PN}-gcc15-stdexcept.patch" )

src_compile() {
	# local=true forces -march=native; disable to respect user flags.
	emake -C bsnes \
		compiler="$(tc-getCXX)" \
		local=false \
		hiro=gtk3
}

src_install() {
	dobin bsnes/out/bsnes

	insinto /usr/share/bsnes/Database
	doins bsnes/Database/*.bml

	insinto /usr/share/bsnes/Shaders
	doins -r shaders/.

	domenu bsnes/target-bsnes/resource/bsnes.desktop
	doicon -s 256 bsnes/target-bsnes/resource/bsnes.png
	doicon -s scalable bsnes/target-bsnes/resource/bsnes.svg

	dodoc README.md CREDITS.md
}
