# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo flag-o-matic toolchain-funcs

DESCRIPTION="Reimplementation of the game engine of Dune II"
HOMEPAGE="https://github.com/OpenDUNE/OpenDUNE"
SRC_URI="https://github.com/OpenDUNE/OpenDUNE/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/OpenDUNE-${PV}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="media-libs/libsdl2"
RDEPEND="${DEPEND}"

src_prepare() {
	default
	# The custom configure forces -O2 -fomit-frame-pointer in release mode;
	# drop it so the user's flags decide optimisation. -Wno-variadic-macros
	# only silences a warning, so it stays.
	sed -i 's/-O2 -fomit-frame-pointer -Wno-variadic-macros/-Wno-variadic-macros/' \
		config.lib || die
	# The gcc version check does `-dumpversion | cut -c 1,3`, which turns a
	# two-digit major (gcc 16 -> "16") into "1" and misreads it as gcc 1.x
	# ("older than 3.3"). Take the major and pad with a trailing 0 so modern
	# compilers pass every version gate.
	# shellcheck disable=SC2016
	sed -i -e 's@cut -c 1,3`@cut -d. -f1`0@' config.lib || die
}

src_configure() {
	# types.h does `typedef ... bool`, illegal now that C23 makes bool a
	# keyword; build as C17.
	append-flags -std=gnu17
	tc-export CC
	# This is a hand-written configure, not autotools: --prefix-dir is the
	# install prefix and --install-dir is the staging root (set at install
	# time). SDL2 is auto-detected but request it explicitly.
	edo ./configure \
		--prefix-dir="${EPREFIX}/usr" \
		--binary-dir=bin \
		--data-dir="share/${PN}" \
		--with-sdl2 \
		CFLAGS="${CFLAGS}" \
		LDFLAGS="${LDFLAGS}"
}

src_install() {
	emake install INSTALL_DIR="${D}"
	einstalldocs
}

pkg_postinst() {
	elog "OpenDUNE needs the original Dune II 1.07 data files (including"
	elog "dune2.exe). Copy them into ~/.config/${PN}/data or a data/ directory"
	elog "in the working directory. See the installed README for details."
}
