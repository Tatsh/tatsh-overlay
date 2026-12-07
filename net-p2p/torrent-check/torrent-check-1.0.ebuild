# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo toolchain-funcs

DESCRIPTION="Catalog a .torrent file and verify the content hashes of downloaded files"
HOMEPAGE="https://github.com/xmseed234/torrent-check"
SRC_URI="https://github.com/xmseed234/torrent-check/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Unlicense"
SLOT="0"
KEYWORDS="~amd64"

PATCHES=( "${FILESDIR}/${PN}-forward-declaration.patch" )

src_compile() {
	# No build system; upstream's Linux command with large-file support.
	# shellcheck disable=SC2086
	edo "$(tc-getCC)" ${CFLAGS} ${CPPFLAGS} -D_FILE_OFFSET_BITS=64 -DUSE_FTELLO ${LDFLAGS} \
		-o torrentcheck torrentcheck.c sha1.c
}

src_install() {
	dobin torrentcheck
	dodoc README.md torrentcheck.txt
}
