# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo toolchain-funcs

DESCRIPTION="Print, modify or create PS4 param.sfo files and read SFO data from PKG files"
HOMEPAGE="https://github.com/hippie68/sfo"
SRC_URI="https://github.com/hippie68/sfo/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"

src_compile() {
	# shellcheck disable=SC2086
	edo "$(tc-getCC)" ${CFLAGS} ${CPPFLAGS} ${LDFLAGS} -o sfo sfo.c
}

src_install() {
	dobin sfo
	dodoc README.md
}
