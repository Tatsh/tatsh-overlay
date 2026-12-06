# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="Command line based toolkit to analyze PE (Portable Executable) files"
HOMEPAGE="https://github.com/mentebinaria/readpe"
SRC_URI="https://github.com/mentebinaria/readpe/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${P}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="dev-libs/openssl:="
DEPEND="${RDEPEND}"

src_prepare() {
	default
	# Upstream forces -O2 and -ffast-math (the latter changes FP semantics);
	# respect the user's flags instead.
	sed -i -r -e 's/-O2 -ffast-math//' -e 's/override CFLAGS \+= -O2/override CFLAGS +=/' \
		lib/libpe/Makefile src/Makefile src/plugins/Makefile || die
}

src_compile() {
	# libdir feeds pluginsdir, which is baked into pev as PLUGINSDIR, so it must
	# match the install location (multilib: lib64, not lib).
	emake \
		CC="$(tc-getCC)" \
		prefix="${EPREFIX}/usr" \
		libdir="${EPREFIX}/usr/$(get_libdir)"
}

src_install() {
	emake install \
		prefix="${EPREFIX}/usr" \
		libdir="${EPREFIX}/usr/$(get_libdir)" \
		DESTDIR="${D}"
	einstalldocs
}
