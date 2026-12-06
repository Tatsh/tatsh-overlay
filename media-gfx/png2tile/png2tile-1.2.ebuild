# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Convert PNG images to Sega 8-bit console tile formats"
HOMEPAGE="https://github.com/yuv422/png2tile"
SRC_URI="https://github.com/yuv422/png2tile/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

# Project code is MIT; the bundled lodepng is under the zlib license.
LICENSE="MIT ZLIB"
SLOT="0"
KEYWORDS="~amd64"

src_install() {
	# Upstream installs to the prefix root (DESTINATION .); install the
	# binary into a sane location instead.
	dobin "${BUILD_DIR}/png2tile"
	einstalldocs
}
