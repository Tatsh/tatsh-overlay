# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools flag-o-matic

DESCRIPTION="Cross-platform multi-machine emulator inspired by the Linux kernel"
HOMEPAGE="https://github.com/sronsse/emux"
SRC_URI="https://github.com/sronsse/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="media-libs/libsdl2"
DEPEND="${RDEPEND}"
BDEPEND="virtual/pkgconfig"

src_prepare() {
	# Unprototyped () declarations (e.g. audio_init) are rejected under the C23
	# default where () means (void); build as C17.
	append-flags -std=gnu17
	default
	# Respect user flags: drop compiler and automake -Werror.
	sed -i -e 's/ -Werror//g' Makefile.am || die
	sed -i -e 's/ -Werror//' configure.ac || die
	eautoreconf
}
