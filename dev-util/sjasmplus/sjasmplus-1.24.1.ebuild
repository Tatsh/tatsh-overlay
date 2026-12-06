# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Z80 cross-assembler with Lua scripting and ZX Spectrum support"
HOMEPAGE="https://github.com/z00m128/sjasmplus"
SRC_URI="https://github.com/z00m128/sjasmplus/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

src_configure() {
	# ENABLE_LUA pulls in the LuaBridge git submodule (not shipped in the
	# release tarball) and ADD_UNIT_TESTS needs the unittest-cpp submodule, so
	# both are disabled. lua5.5 itself is bundled in-tree.
	local mycmakeargs=(
		-DENABLE_LUA=OFF
		-DADD_UNIT_TESTS=OFF
	)
	cmake_src_configure
}
