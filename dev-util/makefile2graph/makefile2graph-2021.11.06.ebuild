# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="Create a graph of dependencies from GNU Make"
HOMEPAGE="https://github.com/lindenb/makefile2graph"
SRC_URI="https://github.com/lindenb/makefile2graph/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

RDEPEND="dev-build/make"
BDEPEND="test? ( media-gfx/graphviz )"

src_compile() {
	emake CC="$(tc-getCC)"
}

src_install() {
	emake DESTDIR="${D}" prefix="${EPREFIX}/usr" pkgdocdir="${EPREFIX}/usr/share/doc/${PF}" install
	rm "${ED}/usr/share/doc/${PF}/LICENSE" || die
}
