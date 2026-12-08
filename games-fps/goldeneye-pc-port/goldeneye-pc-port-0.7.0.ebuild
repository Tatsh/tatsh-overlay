# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic

DESCRIPTION="Native PC port of the Nintendo 64 game GoldenEye 007"
HOMEPAGE="https://github.com/jkdansereau/goldeneye-pc-port"
SRC_URI="https://github.com/jkdansereau/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libglvnd
	media-libs/libsdl2
	virtual/opengl
	virtual/zlib
"
RDEPEND="${DEPEND}"

src_configure() {
	# The N64 libultra shims declare the same symbols across TUs; LTO's
	# cross-unit merge rejects them (function redeclared as variable). Disable.
	filter-lto

	# ROMID selects which region's assets the binary expects to read from the
	# user-supplied ROM at runtime; ntsc-final is the US release.
	local mycmakeargs=(
		-DROMID=ntsc-final
	)
	cmake_src_configure
}

src_install() {
	# Upstream defines no install() rules; the build only emits the binary,
	# named ge007.<arch>. The user supplies their own GoldenEye 007 ROM at
	# runtime, placed in a data/ directory next to the binary (see README).
	dobin "${BUILD_DIR}"/ge007*
	einstalldocs
}
