# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit flag-o-matic toolchain-funcs

MY_TAG="r${PV}"

DESCRIPTION="Commander X16 emulator"
HOMEPAGE="https://github.com/X16Community/x16-emulator"
SRC_URI="https://github.com/X16Community/${PN}/archive/refs/tags/${MY_TAG}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${MY_TAG}"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libsdl2
	virtual/zlib
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_prepare() {
	default
	# Respect the user's flags: drop -Werror and the forced -O3/-g/LTO, and
	# let the user's CFLAGS/LDFLAGS through.
	# shellcheck disable=SC2016 # $(EXTRA_CFLAGS) etc. are Makefile vars
	sed -i -e 's/-O3 -Wall -Werror -g/-Wall/' \
		-e '/CFLAGS+=-flto/d' -e '/LDFLAGS+=-flto/d' \
		-e 's|^CFLAGS=\(.*\)|CFLAGS=\1 $(EXTRA_CFLAGS)|' \
		-e 's|^LDFLAGS=\(.*\)|LDFLAGS=\1 $(EXTRA_LDFLAGS)|' \
		Makefile || die
}

src_compile() {
	emake CC="$(tc-getCC)" CXX="$(tc-getCXX)" \
		EXTRA_CFLAGS="${CFLAGS}" EXTRA_LDFLAGS="${LDFLAGS}" \
		x16emu makecart
}

src_install() {
	dobin x16emu makecart
	dodoc README.md
}
