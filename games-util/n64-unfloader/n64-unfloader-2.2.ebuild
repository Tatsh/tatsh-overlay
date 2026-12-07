# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="USB uploader and debug library for N64 flashcarts"
HOMEPAGE="https://github.com/buu342/N64-UNFLoader"
SRC_URI="https://github.com/buu342/N64-UNFLoader/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/N64-UNFLoader-${PV}/UNFLoader"

LICENSE="WTFPL-2"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-embedded/libftdi:1
	sys-libs/ncurses:=[unicode(+)]
	virtual/libudev
	virtual/libusb:1
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_prepare() {
	default
	# Link dynamically against system libftdi1/libusb instead of the bundled
	# static archives.
	sed -i \
		-e 's/-l:libftdi1.a -l:libusb-1.0.a -ludev/-lftdi1 -lusb-1.0 -ludev/' \
		Makefile || die
	# Pull in libtinfow alongside libncursesw; with -Wl,--as-needed the
	# indirect tinfow dependency is otherwise dropped (DSO missing from
	# command line). The $(shell ...) is literal Makefile syntax.
	# shellcheck disable=SC2016
	sed -i \
		-e 's/-lncursesw/$(shell $(PKG_CONFIG) --libs ncursesw)/' \
		Makefile || die
}

src_compile() {
	# The Makefile uses CFLAGS as the only compile/link flag variable and
	# hardcodes -O3; override it so user flags are respected and forced
	# optimisation is dropped.
	emake \
		CXX="$(tc-getCXX)" \
		PKG_CONFIG="$(tc-getPKG_CONFIG)" \
		CFLAGS="${CXXFLAGS} ${LDFLAGS} -D LINUX -D_XOPEN_SOURCE_EXTENDED -std=c++11"
}

src_install() {
	dobin UNFLoader
	dodoc README.md
}
