# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Tools for extracting and creating PS Vita backup images"
HOMEPAGE="https://github.com/yifanlu/psvimgtools"
SRC_URI="https://github.com/yifanlu/psvimgtools/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${P}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-libs/libgcrypt:=
	virtual/zlib
"
RDEPEND="${DEPEND}"

src_prepare() {
	find . -name CMakeLists.txt -exec sed -i -e 's/cmake_minimum_required(VERSION [0-9.]*)/cmake_minimum_required(VERSION 3.10)/' {} + || die
	cmake_src_prepare
}
