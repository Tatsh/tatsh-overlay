# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit flag-o-matic toolchain-funcs

DESCRIPTION="A Macintosh II emulator that runs A/UX"
HOMEPAGE="https://github.com/pruten/shoebill"
SRC_URI="https://github.com/pruten/shoebill/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libglvnd
	media-libs/libsdl2
"
RDEPEND="${DEPEND}"
BDEPEND="dev-lang/perl"

src_prepare() {
	default
	# sys_errlist[] was removed from glibc headers (>=2.32); use strerror().
	sed -i -e 's/sys_errlist\[errno\]/strerror(errno)/' sdl-gui/sdl.c || die
}

src_compile() {
	# Reproduces upstream sdl-gui/lin_build.sh: preprocess the core sources with
	# macro.pl, build and run the instruction-decoder generator, then link the
	# SDL frontend. Uses the user toolchain and flags instead of upstream's
	# hard-coded gcc -O3 -flto.
	# 2015-era pre-C99 code: GCC 15+ makes implicit-int and unprototyped ()
	# hard errors. -std=gnu17 restores old prototype semantics and -fpermissive
	# downgrades the remaining permerrors to warnings.
	append-flags -std=gnu17 -fpermissive

	cd sdl-gui || die

	local f files=()
	for f in adb fpu mc68851 mem via floppy core_api cpu dis; do
		perl ../core/macro.pl "../core/${f}.c" "${f}.post.c" || die
		files+=( "${f}.post.c" )
	done
	for f in SoftFloat/softfloat atrap_tab coff exception macii_symbols redblack \
		scsi video filesystem alloc_pool toby_frame_buffer ethernet sound; do
		files+=( "../core/${f}.c" )
	done

	# shellcheck disable=SC2086
	$(tc-getCC) ${CFLAGS} ${LDFLAGS} ../core/decoder_gen.c -o decoder_gen || die
	./decoder_gen inst . || die
	./decoder_gen dis . || die

	# shellcheck disable=SC2086
	$(tc-getCC) ${CFLAGS} ${LDFLAGS} "${files[@]}" sdl.c \
		-lpthread -lm -lSDL2 -lGL -o shoebill || die
}

src_install() {
	dobin sdl-gui/shoebill
	dodoc README.md
}
