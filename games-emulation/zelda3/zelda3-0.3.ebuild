# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit flag-o-matic toolchain-funcs

DESCRIPTION="Reverse-engineered reimplementation of The Legend of Zelda: A Link to the Past"
HOMEPAGE="https://github.com/snesrev/zelda3"
SRC_URI="https://github.com/snesrev/zelda3/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libsdl2
	media-libs/libglvnd
"
RDEPEND="${DEPEND}"

src_compile() {
	# Upstream uses unprototyped () declarations that GCC 15+ rejects under the
	# C23 default where () means (void); force C17 semantics.
	append-flags -std=gnu17
	# Only build the engine binary; the default target also runs a Python
	# asset extractor that requires a user-supplied ALTTP ROM.
	emake CC="$(tc-getCC)" zelda3
}

src_install() {
	dobin zelda3
	insinto "/usr/share/${PN}"
	doins zelda3.ini
	einstalldocs
}
