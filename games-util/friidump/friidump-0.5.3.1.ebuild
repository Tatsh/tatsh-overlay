# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic

DESCRIPTION="Dump Wii and GameCube discs using certain LG/Hitachi drives"
HOMEPAGE="https://github.com/bradenmcd/friidump"
SRC_URI="https://github.com/bradenmcd/friidump/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${P}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

PATCHES=(
	"${FILESDIR}/${P}-cmake-minimum-required.patch"
	"${FILESDIR}/${P}-gnuinstalldirs.patch"
)

src_prepare() {
	# libfriidump/CMakeLists.txt ships with CRLF line endings; normalise so the
	# LF patch applies cleanly.
	sed -i -e 's/\r$//' libfriidump/CMakeLists.txt || die
	cmake_src_prepare
}

src_configure() {
	# Pre-C99 K&R function definitions in libmultihash trip the C23 default
	# (() means (void)); build as C17.
	append-flags -std=gnu17 -fpermissive -fcommon
	cmake_src_configure
}
