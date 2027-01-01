# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="VADPCM (Nintendo 64) audio encoder and decoder"
HOMEPAGE="https://www.moria.us/vadpcm/ https://github.com/depp/vadpcm"
SRC_URI="https://github.com/depp/vadpcm/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MPL-2.0"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

src_configure() {
	local mycmakeargs=(
		-DBUILD_TESTING="$(usex test ON OFF)"
	)
	cmake_src_configure
}

src_install() {
	# v1.0.0 has no install() rules.
	dobin "${BUILD_DIR}"/{vadpcm,vadpcmstats}
	dodoc README.md
}
