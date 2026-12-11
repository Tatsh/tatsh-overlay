# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

MUSASHI_SHA="313ebf1bd9f4d0d93341eb5ce21fd8a119e9dbdd"
YMFM_SHA="81aec25ccbb98f4873a255f7551ac4dadac59b4a"
Z80_SHA="d64fe10a2274e5e40019b1086bf7d8990cbc5f23"

DESCRIPTION="Static recompilation toolkit for SNK Neo Geo games (m68krecomp)"
HOMEPAGE="https://github.com/sp00nznet/neogeorecomp"
SRC_URI="https://github.com/sp00nznet/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/kstenerud/Musashi/archive/${MUSASHI_SHA}.tar.gz -> musashi-${MUSASHI_SHA}.tar.gz
	https://github.com/aaronsgiles/ymfm/archive/${YMFM_SHA}.tar.gz -> ymfm-${YMFM_SHA}.tar.gz
	https://github.com/superzazu/z80/archive/${Z80_SHA}.tar.gz -> z80-${Z80_SHA}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

src_prepare() {
	rmdir ext/{musashi,ymfm,z80} || die
	mv "${WORKDIR}/Musashi-${MUSASHI_SHA}" ext/musashi || die
	mv "${WORKDIR}/ymfm-${YMFM_SHA}" ext/ymfm || die
	mv "${WORKDIR}/z80-${Z80_SHA}" ext/z80 || die
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DCMAKE_DISABLE_FIND_PACKAGE_SDL2=ON
		-DNEOGEORECOMP_BUILD_TESTS="$(usex test)"
	)
	cmake_src_configure
}

src_install() {
	dobin "${BUILD_DIR}/m68krecomp"
	einstalldocs
	dodoc -r docs
}
