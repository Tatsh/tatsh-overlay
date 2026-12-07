# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

COMMIT="f98b7ae56fcc67aa251c7cc90c211b81e3410c81"

DESCRIPTION="Compact AES-128 block cipher library with common modes of operation"
HOMEPAGE="https://github.com/odzhan/aes_dust"
SRC_URI="https://github.com/odzhan/aes_dust/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/aes_dust-${COMMIT}"

LICENSE="Unlicense"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

PATCHES=( "${FILESDIR}/${PN}-soversion.patch" )

src_configure() {
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=ON
		-DBUILD_TESTING="$(usex test)"
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	dodoc README.md
	dodoc -r docs
}
