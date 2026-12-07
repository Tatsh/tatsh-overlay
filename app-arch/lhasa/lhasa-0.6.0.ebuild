# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools

DESCRIPTION="Free LZH/LHA archive library and lha-compatible decompressor"
HOMEPAGE="https://fragglet.github.io/lhasa/ https://github.com/fragglet/lhasa"
SRC_URI="https://github.com/fragglet/lhasa/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="ISC"
SLOT="0"
KEYWORDS="~amd64"

# Both install /usr/bin/lha.
RDEPEND="!app-arch/lha"

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	econf --disable-static
}

src_test() {
	# The default would run "make test", which only finds the test/ directory.
	emake check
}

src_install() {
	default
	find "${ED}" -name '*.la' -delete || die
}
