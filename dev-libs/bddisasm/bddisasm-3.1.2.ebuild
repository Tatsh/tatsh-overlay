# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Fast, lightweight, x86/x64 instruction decoder and emulator library"
HOMEPAGE="https://github.com/bitdefender/bddisasm"
SRC_URI="https://github.com/bitdefender/bddisasm/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${P}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

src_configure() {
	local mycmakeargs=(
		-DBDD_INCLUDE_ISAGENERATOR_X86=OFF
		-DBDD_INCLUDE_TESTS=OFF
		-DBDD_INCLUDE_FUZZERS=OFF
		-DBDD_LTO=OFF
	)
	cmake_src_configure
}
