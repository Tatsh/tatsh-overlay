# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake toolchain-funcs

SHA="7d1d27f028aa86cd961a89795d0d19a9b3771446"

DESCRIPTION="Encrypt and decrypt PlayStation 3 disc images"
HOMEPAGE="https://github.com/al3xtjames/PS3Dec"
SRC_URI="https://github.com/al3xtjames/PS3Dec/archive/${SHA}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/PS3Dec-${SHA}"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="net-libs/mbedtls:3="
RDEPEND="${DEPEND}"

pkg_pretend() {
	[[ ${MERGE_TYPE} != binary ]] && tc-check-openmp
}

pkg_setup() {
	[[ ${MERGE_TYPE} != binary ]] && tc-check-openmp
}

src_configure() {
	local libdir
	libdir="${ESYSROOT}/usr/$(get_libdir)"
	local mycmakeargs=(
		-DMBEDTLS_INCLUDE_DIR="${ESYSROOT}/usr/include/mbedtls3"
		-DMBEDCRYPTO_LIBRARY="${libdir}/libmbedcrypto-3.so"
		-DMBEDTLS_LIBRARY="${libdir}/libmbedtls-3.so"
		-DMBEDX509_LIBRARY="${libdir}/libmbedx509-3.so"
	)
	cmake_src_configure
}

src_install() {
	dobin "${BUILD_DIR}/${CMAKE_BUILD_TYPE}/PS3Dec"
	einstalldocs
}
