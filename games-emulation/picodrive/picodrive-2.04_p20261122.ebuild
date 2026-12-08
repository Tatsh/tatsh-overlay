# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="Fast MegaDrive, Genesis, Sega CD and 32X emulator"
HOMEPAGE="https://github.com/notaz/picodrive"
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-full.tar.xz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="PicoDrive"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist"

RDEPEND="
	media-libs/libpng:=
	media-libs/libsdl
	virtual/zlib
"
DEPEND="${RDEPEND}"
BDEPEND="virtual/pkgconfig"

src_configure() {
	tc-export CC
	# The generic desktop target's libpicofe uses SDL 1.2 APIs (SDL_Overlay
	# etc.), so build against SDL 1.2. configure tests [ -x "$SDL_CONFIG" ]
	# without a PATH search, so it needs an absolute path to sdl-config.
	SDL_CONFIG="${ESYSROOT}/usr/bin/sdl-config" ./configure \
		--platform=generic \
		--with-zlib=no || die
	# The bundled zstd references x86-64 asm decode symbols whose .S file the
	# picodrive build never assembles; fall back to the C implementation.
	echo 'CFLAGS += -DZSTD_DISABLE_ASM=1' >> config.mak || die
}

src_compile() {
	emake
}

src_install() {
	dobin picodrive
	einstalldocs
}
