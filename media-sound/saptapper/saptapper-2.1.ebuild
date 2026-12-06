# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Convert Game Boy Advance sound data into GSF files"
HOMEPAGE="https://github.com/loveemu/saptapper"
SRC_URI="https://github.com/loveemu/saptapper/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="LGPL-3"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="virtual/zlib"
RDEPEND="${DEPEND}"

src_install() {
	# Upstream CMake defines no install rule.
	dobin "${BUILD_DIR}/saptapper"
	einstalldocs
}
