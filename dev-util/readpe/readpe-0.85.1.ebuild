# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="PE (Portable Executable) analysis toolkit, formerly pev"
HOMEPAGE="https://github.com/mentebinaria/readpe"
SRC_URI="https://github.com/mentebinaria/readpe/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="dev-libs/openssl:="
RDEPEND="${DEPEND}"

src_prepare() {
	default
	# Respect user flags: drop the forced -O2 -ffast-math (override CFLAGS +=).
	sed -i 's/-O2 -ffast-math //' lib/libpe/Makefile src/Makefile || die
}

src_compile() {
	emake CC="$(tc-getCC)" prefix="${EPREFIX}/usr" libdir="${EPREFIX}/usr/$(get_libdir)"
}

src_install() {
	emake DESTDIR="${D}" prefix="${EPREFIX}/usr" libdir="${EPREFIX}/usr/$(get_libdir)" install
	einstalldocs
}
