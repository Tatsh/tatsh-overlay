# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic shell-completion toolchain-funcs

DESCRIPTION="Print images in the terminal"
HOMEPAGE="https://github.com/posva/catimg"
SRC_URI="https://github.com/posva/catimg/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="dev-libs/stb"
BDEPEND="virtual/pkgconfig"

PATCHES=(
	"${FILESDIR}/${PN}-n-colors.patch"
	"${FILESDIR}/${PN}-respect-build-type.patch"
)

src_prepare() {
	cmake_src_prepare
	rm src/stb_image.h || die
}

src_configure() {
	append-cppflags "$($(tc-getPKG_CONFIG) --cflags stb)"
	cmake_src_configure
}

src_install() {
	cmake_src_install
	dozshcomp completion/_catimg
	dodoc README.md
}
