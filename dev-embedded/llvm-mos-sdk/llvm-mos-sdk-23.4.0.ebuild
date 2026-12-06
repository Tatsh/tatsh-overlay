# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Platform libraries and headers for the llvm-mos 6502 toolchain"
HOMEPAGE="https://llvm-mos.org/ https://github.com/llvm-mos/llvm-mos-sdk"
SRC_URI="https://github.com/llvm-mos/llvm-mos-sdk/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

# Dual licensed Apache-2.0-with-LLVM-exceptions, with picolibc (BSD) and
# various platform ROM/runtime pieces.
LICENSE="Apache-2.0-with-LLVM-exceptions BSD BSD-2 ISC MIT public-domain"
SLOT="0"
KEYWORDS="~amd64"

# The SDK installs alongside, and is built by, the matching llvm-mos compiler.
DEPEND="~sys-devel/llvm-mos-24.0.0_p20261025"
RDEPEND="${DEPEND}"

MOS_PREFIX="/usr/lib/llvm-mos"

src_prepare() {
	# The platform clang wrappers are created by an install(SCRIPT), which
	# unlike install(TARGETS) does not honour DESTDIR, so they would be
	# written outside the image (and lost). Make the script DESTDIR-aware.
	# shellcheck disable=SC2016 # $ENV{DESTDIR} and ${bindir} are CMake literals
	sed -i -e 's|WORKING_DIRECTORY ${bindir})|WORKING_DIRECTORY "$ENV{DESTDIR}${bindir}")|' \
		-e '/^  execute_process(/i\  file(MAKE_DIRECTORY "$ENV{DESTDIR}${bindir}")' \
		cmake/install-clang-symlink.cmake || die
	grep -q 'DESTDIR' cmake/install-clang-symlink.cmake || die "symlink DESTDIR patch failed"
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		# Build and install into the llvm-mos tree, as upstream intends.
		-DCMAKE_INSTALL_PREFIX="${EPREFIX}${MOS_PREFIX}"
		-DLLVM_MOS="${EPREFIX}${MOS_PREFIX}"
		-DLLVM_MOS_BOOTSTRAP_COMPILER=OFF
		-DLLVM_MOS_BUILD_EXAMPLES=OFF
	)
	cmake_src_configure
}
