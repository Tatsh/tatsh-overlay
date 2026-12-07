# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo toolchain-funcs

MY_PV="v${PV/_p/_f0}"

DESCRIPTION="6502 assembler (asm6) with NES/Famicom development extensions"
HOMEPAGE="https://github.com/freem/asm6f"
SRC_URI="https://github.com/freem/asm6f/archive/refs/tags/${MY_PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${MY_PV#v}"

LICENSE="freedist"
SLOT="0"
KEYWORDS="~amd64"

src_compile() {
	# The Makefile hardcodes gcc and -Oz.
	# shellcheck disable=SC2086
	edo "$(tc-getCC)" ${CFLAGS} ${CPPFLAGS} ${LDFLAGS} -o asm6f asm6f.c
}

src_install() {
	dobin asm6f
	dodoc readme.txt readme-original.txt
}
