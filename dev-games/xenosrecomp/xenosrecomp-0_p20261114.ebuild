# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LLVM_COMPAT=( 22 23 )

inherit cmake flag-o-matic llvm-r2

DESCRIPTION="Tool for converting Xbox 360 shaders to HLSL"
HOMEPAGE="https://github.com/hedge-dev/XenosRecomp"
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-full.tar.xz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# std::execution with libstdc++ links against TBB. fmt, xxHash, zstd and
# smol-v are bundled; DirectXShaderCompiler is a prebuilt library shipped by
# the dxc-bin submodule.
RDEPEND="dev-cpp/tbb:="
# The sources rely on MSVC-style anonymous structs inside unions, which GCC
# rejects even with -fms-extensions; upstream targets Clang, so build with it.
# shellcheck disable=SC2016
DEPEND="
	${RDEPEND}
	$(llvm_gen_dep 'llvm-core/clang:${LLVM_SLOT}')
"

src_configure() {
	local clangpath="${ESYSROOT}/usr/lib/llvm/${LLVM_SLOT}/bin"
	export CC="${clangpath}/clang" CXX="${clangpath}/clang++"
	strip-unsupported-flags
	# Clang treats -flto=auto as full (single-threaded) LTO; use thin LTO.
	replace-flags -flto=auto -flto=thin
	# Find the prebuilt libdxcompiler.so from its private install directory.
	append-ldflags "-Wl,-rpath,${EPREFIX}/usr/$(get_libdir)/${PN}"
	local mycmakeargs=(
		# pch.h force-includes the DirectXShaderCompiler headers (dxcapi.h,
		# WinAdapter.h) that the sources use without including directly; the
		# eclass disables PCH by default, so re-enable it.
		-DCMAKE_DISABLE_PRECOMPILE_HEADERS=OFF
		# Link the bundled fmt statically so no uninstalled libfmt.so is needed.
		-DBUILD_SHARED_LIBS=OFF
	)
	cmake_src_configure
}

src_install() {
	dobin "${BUILD_DIR}/XenosRecomp/XenosRecomp"
	# The binary links the prebuilt DirectXShaderCompiler library.
	exeinto "/usr/$(get_libdir)/${PN}"
	doexe "${S}/thirdparty/dxc-bin/lib/x64/libdxcompiler.so"
}
