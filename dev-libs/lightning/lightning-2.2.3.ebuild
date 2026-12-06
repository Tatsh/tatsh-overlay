# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="GNU lightning run-time code generation (JIT) library"
HOMEPAGE="https://www.gnu.org/software/lightning/"
SRC_URI="mirror://gnu/lightning/lightning-${PV}.tar.gz"

LICENSE="LGPL-3+"
SLOT="0"
KEYWORDS="~amd64"

src_configure() {
	# Build the shared library (consumers such as dev-libs/lightrec link it via
	# find_library); keep the static archive too.
	econf --enable-shared --enable-static --disable-devel-disassembler
}
