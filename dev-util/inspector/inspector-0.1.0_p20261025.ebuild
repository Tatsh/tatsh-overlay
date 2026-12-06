# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LLVM_COMPAT=( 22 )

inherit cmake llvm-r2

# No upstream release/tag exists; pin to the commit dated 2026-10-25.
MY_COMMIT="5258113ac2c3f97fab5541f3f31cd0d902cde24a"

DESCRIPTION="Interactive C++ REPL and runtime object inspector built on clang"
HOMEPAGE="https://github.com/inspector-repl/inspector"
SRC_URI="https://github.com/inspector-repl/inspector/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${MY_COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# clang-repl APIs changed after LLVM 22; the code does not yet build against 23.
# replxx is vendored in third_party (plain in-tree source), so no extra dep.
# shellcheck disable=SC2016
DEPEND="$(llvm_gen_dep '
	llvm-core/clang:${LLVM_SLOT}=
	llvm-core/llvm:${LLVM_SLOT}=
')"
RDEPEND="${DEPEND}"

src_configure() {
	local prefix="${ESYSROOT}/usr/lib/llvm/${LLVM_SLOT}"
	local mycmakeargs=(
		-DLLVM_DIR="${prefix}/$(get_libdir)/cmake/llvm"
		-DClang_DIR="${prefix}/$(get_libdir)/cmake/clang"
		# The test harness compiles and runs a REPL probe at build time, which
		# trips a clang assertion; it is not part of the shipped tool.
		-DBUILD_TESTING=OFF
	)
	cmake_src_configure
}
