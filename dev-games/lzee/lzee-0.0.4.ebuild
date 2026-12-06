# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo toolchain-funcs

DESCRIPTION="LZE compressor with enhanced Z80 decompressors (LZEe/LZEee)"
HOMEPAGE="https://github.com/uniabis/lzee"
SRC_URI="https://github.com/uniabis/lzee/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${P}"

LICENSE="ZLIB"
SLOT="0"
KEYWORDS="~amd64"

src_prepare() {
	default
	# lzee.c uses the obsolete CLK_TCK macro (removed; use CLOCKS_PER_SEC) and
	# ends with a stray DOS EOF byte (0x1A) that modern GCC rejects.
	sed -i -e 's/CLK_TCK/CLOCKS_PER_SEC/' -e 's/\x1a//g' lzee.c || die
}

src_compile() {
	# shellcheck disable=SC2046,SC2086
	edo $(tc-getCC) ${CFLAGS} ${LDFLAGS} lzee.c -o lzee
}

src_install() {
	dobin lzee
	dodoc readme.md
	docinto asm
	dodoc ./*.asm
}
