# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

# The clowncommon git submodule (one header).
CLOWNCOMMON_COMMIT="37d1efd90725a7c30dce5f38ea14f1bc3c29a52f"

DESCRIPTION="Motorola 68000 assembler, compatible with SN 68k (asm68k)"
HOMEPAGE="https://github.com/Clownacy/clownassembler"
SRC_URI="
	https://github.com/Clownacy/clownassembler/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Clownacy/clowncommon/archive/${CLOWNCOMMON_COMMIT}.tar.gz
		-> clowncommon-${CLOWNCOMMON_COMMIT}.gh.tar.gz
"

LICENSE="AGPL-3 0BSD"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

src_prepare() {
	rmdir clowncommon || die
	mv "${WORKDIR}/clowncommon-${CLOWNCOMMON_COMMIT}" clowncommon || die
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=( -DBUILD_TESTING="$(usex test)" )
	cmake_src_configure
}

src_test() {
	# These assemble disassemblies from git submodules that are not shipped.
	local CMAKE_SKIP_TESTS=( '^sonic_' '^mean_bean_machine_' '^z80_' )
	cmake_src_test
}

src_install() {
	# The CMake project has no install rules.
	dobin "${BUILD_DIR}"/{clownassembler,clownassembler_asm68k}
	dodoc README.md
}
