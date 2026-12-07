# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

COMMIT="a475e7ad86595e98070e445a93c5418f1d4edd56"

DESCRIPTION="Convert between WAV and the SNES BRR sample format"
HOMEPAGE="https://github.com/Optiroc/BRRtools"
SRC_URI="https://github.com/Optiroc/BRRtools/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/BRRtools-${COMMIT}"

LICENSE="freedist"
SLOT="0"
KEYWORDS="~amd64"

src_compile() {
	# The Makefile hardcodes gcc and -O3.
	emake CC="$(tc-getCC)" FLAGS="--std=c99 ${CFLAGS} ${CPPFLAGS} ${LDFLAGS}"
}

src_install() {
	dobin bin/{brr_decoder,brr_encoder,spc_decoder}
	dodoc README.md
}
