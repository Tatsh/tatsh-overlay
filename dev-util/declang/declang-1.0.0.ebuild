# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake edo flag-o-matic go-env

MY_TAG="swift5.10-v${PV}"

DESCRIPTION="Anti-hacking obfuscating compiler based on Clang and Obfuscator-LLVM"
HOMEPAGE="https://github.com/DeNA/DeClang"
SRC_URI="https://github.com/DeNA/DeClang/archive/refs/tags/${MY_TAG}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/DeClang-${MY_TAG}"
CMAKE_USE_DIR="${S}/llvm"

LICENSE="Apache-2.0 Apache-2.0-with-LLVM-exceptions UoI-NCSA"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="virtual/zlib:="
RDEPEND="${DEPEND}"
BDEPEND="dev-lang/go"

src_prepare() {
	# What script/build.sh does for the open source passes.
	ln -sfn ../../../AntiHackOSS/clang/DeClangExtraProcess.cpp clang/lib/Driver/DeClangExtraProcess.cpp || die
	ln -sfn ../../../AntiHackOSS/src llvm/lib/Transforms/AntiHack || die
	ln -sfn ../../../../AntiHackOSS/include llvm/include/llvm/Transforms/AntiHack || die
	cmake_src_prepare
}

src_configure() {
	# This LLVM 17 based tree relies on <cstdint> arriving through other
	# standard headers, which newer GCC no longer does.
	append-cxxflags -include cstdint

	# Upstream builds in release mode. Its obfuscation passes rely on LLVM
	# assertions being compiled out; Gentoo's build type leaves them in.
	append-flags -DNDEBUG

	# GCC's LTO miscompiles the obfuscation passes (flattening valid IR
	# then crashes); upstream builds without LTO.
	filter-lto

	local mycmakeargs=(
		-DCMAKE_INSTALL_PREFIX="${EPREFIX}/usr/lib/${PN}"
		-DCLANG_DEFAULT_RTLIB=libgcc
		-DLLVM_DISTRIBUTION_COMPONENTS="clang;clang-resource-headers"
		-DLLVM_ENABLE_PROJECTS=clang
		-DLLVM_ENABLE_ZSTD=OFF
		# Static LLVM libraries, as upstream builds them.
		-DBUILD_SHARED_LIBS=OFF
		# Upstream ships release builds; its obfuscation passes trip LLVM
		# assertions that are compiled out there.
		-DLLVM_ENABLE_ASSERTIONS=OFF
		-DLLVM_INCLUDE_BENCHMARKS=OFF
		-DLLVM_INCLUDE_EXAMPLES=OFF
		-DLLVM_INCLUDE_TESTS=OFF
		# Each link of a static LLVM tool takes several GiB with LTO.
		-DLLVM_PARALLEL_LINK_JOBS=1
		# The targets upstream supports.
		-DLLVM_TARGETS_TO_BUILD="AArch64;ARM;X86"
	)
	cmake_src_configure
}

src_compile() {
	cmake_build distribution

	go-env_set_compile_environment
	cd AntiHackOSS/tools/config || die
	edo go build -trimpath -o gen_config GenConfig.go
}

src_install() {
	DESTDIR="${D}" cmake_build install-distribution

	dobin AntiHackOSS/tools/config/gen_config
	dosym "../lib/${PN}/bin/clang" "/usr/bin/${PN}"
	dosym "../lib/${PN}/bin/clang++" "/usr/bin/${PN}++"

	insinto "/usr/share/${PN}"
	doins AntiHackOSS/tools/config/config.pre.json
	dodoc README.md
}
