# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo toolchain-funcs

DESCRIPTION="Converts images into PlayStation TIM files"
HOMEPAGE="https://github.com/Lameguy64/img2tim"
SRC_URI="https://github.com/Lameguy64/img2tim/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="media-libs/freeimage"
RDEPEND="${DEPEND}"

src_compile() {
	# Upstream ships only a Code::Blocks project, so compile the two
	# translation units directly against the system FreeImage library.
	# shellcheck disable=SC2086
	edo "$(tc-getCXX)" ${CPPFLAGS} ${CXXFLAGS} ${LDFLAGS} \
		-o img2tim main.cpp tim.cpp -lfreeimage
}

src_install() {
	dobin img2tim
	dodoc README.md img2tim.txt
}
