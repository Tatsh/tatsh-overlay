# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LLVM_COMPAT=( 23 )

inherit cmake llvm-r2

MY_P="${PN}-v_${PV}"

DESCRIPTION="Clang-based tool that shows what the compiler makes of C++ code"
HOMEPAGE="https://cppinsights.io/ https://github.com/andreasfertig/cppinsights"
SRC_URI="https://github.com/andreasfertig/cppinsights/archive/refs/tags/v_${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_P}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
# The expected outputs come from libc++ and upstream's Clang build: with
# libstdc++ 59 of 572 differ in library internals (__normal_iterator for
# __wrap_iter) and Clang 23 brace printing.
RESTRICT="test"

# shellcheck disable=SC2016
DEPEND="
	$(llvm_gen_dep '
		llvm-core/clang:${LLVM_SLOT}
		llvm-core/llvm:${LLVM_SLOT}
	')
"
RDEPEND="${DEPEND}"

PATCHES=(
	"${FILESDIR}/${PN}-main-file-includes.patch"
	"${FILESDIR}/${PN}-resource-dir.patch"
)

src_prepare() {
	sed -i -e '/add_definitions(-Werror)/d' CMakeLists.txt || die
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DINSIGHTS_LLVM_CONFIG="$(get_llvm_prefix)/bin/llvm-config"
		# Gentoo ships the shared libclang-cpp and libLLVM only.
		-DCLANG_LINK_CLANG_DYLIB=ON
		-DLLVM_LINK_LLVM_DYLIB=ON
		# Gentoo keeps the builtin headers outside the LLVM libdir.
		-DINSIGHTS_CLANG_RESOURCE_DIR="${EPREFIX}/usr/lib/clang/${LLVM_SLOT}"
		-DINSIGHTS_STRIP=OFF
		-DINSIGHTS_TIDY=OFF
		-DINSIGHTS_IWYU=OFF
	)
	cmake_src_configure
}
