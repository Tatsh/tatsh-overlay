# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic

# The commit that llvm-mos-sdk 23.4.0 was released with. llvm-mos has no
# versioned releases.
MY_COMMIT="a40207a371b60ff787ece46817d9c0f62eada719"

DESCRIPTION="LLVM, Clang and LLD for the MOS 6502 and related processors"
HOMEPAGE="https://llvm-mos.org/ https://github.com/llvm-mos/llvm-mos"
SRC_URI="https://github.com/llvm-mos/llvm-mos/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${MY_COMMIT}"
CMAKE_USE_DIR="${S}/llvm"

LICENSE="Apache-2.0-with-LLVM-exceptions UoI-NCSA"
SLOT="0"
KEYWORDS="~amd64"

src_configure() {
	# The build cross-compiles compiler-rt for the 6502, where host arch
	# flags like -march=native are invalid. Strip them for the whole build;
	# the host tools don't need them.
	filter-flags '-march=*' '-mtune=*' '-mcpu=*'

	local mycmakeargs=(
		-C "${S}/clang/cmake/caches/MOS.cmake"
		# Kept apart from the system LLVM, as llvm-mos-sdk expects.
		-DCMAKE_INSTALL_PREFIX="${EPREFIX}/usr/lib/${PN}"
		# Static LLVM libraries, as upstream builds them.
		-DBUILD_SHARED_LIBS=OFF
		-DLLVM_INCLUDE_BENCHMARKS=OFF
		-DLLVM_INCLUDE_EXAMPLES=OFF
		-DLLVM_INCLUDE_TESTS=OFF
		# Each link of a static LLVM tool takes several GiB with LTO.
		-DLLVM_PARALLEL_LINK_JOBS=1
	)
	cmake_src_configure
}

src_compile() {
	cmake_build distribution
}

src_install() {
	DESTDIR="${D}" cmake_build install-distribution

	# Clang picks the target from the name it is run as (mos-clang and the
	# mos-<platform>-clang wrappers from llvm-mos-sdk), so put the whole
	# directory on PATH after the system one.
	newenvd - "60${PN}" <<-EOF2
		PATH="${EPREFIX}/usr/lib/${PN}/bin"
		ROOTPATH="${EPREFIX}/usr/lib/${PN}/bin"
	EOF2
	dodoc README.md
}
