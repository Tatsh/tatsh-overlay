# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="Fork of xkas v14, a multi-architecture cross assembler"
HOMEPAGE="https://github.com/devinacker/xkas-plus"
SRC_URI="https://github.com/devinacker/xkas-plus/archive/refs/tags/v14%2B1.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/xkas-plus-14-1"

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64"

src_prepare() {
	default
	# Respect user flags: drop the forced -static link and the -s pre-strip.
	sed -i 's/ -s -I\. -static/ -I./' Makefile || die
}

src_compile() {
	emake CXX="$(tc-getCXX)"
}

src_install() {
	dobin xkas
	dodoc README.md
}
