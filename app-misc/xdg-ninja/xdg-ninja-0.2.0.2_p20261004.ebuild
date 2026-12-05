# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit optfeature

# Upstream asks packagers to follow git HEAD; tagged releases are stale.
MY_COMMIT="ebf481aee21326cacb87bcb628b19be53b00db82"

DESCRIPTION="Find files and directories in \$HOME that could move to XDG base directories"
HOMEPAGE="https://github.com/b3nj5m1n/xdg-ninja"
SRC_URI="https://github.com/b3nj5m1n/${PN}/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${MY_COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="app-misc/jq"

# The Haskell xdgnj helper is for writing new program entries and is not
# needed to run the checks.
src_compile() {
	:
}

src_install() {
	emake DESTDIR="${D}" PREFIX="${EPREFIX}/usr" install
	rm "${ED}/usr/share/doc/${PN}/LICENSE" || die
	mv "${ED}/usr/share/doc/${PN}" "${ED}/usr/share/doc/${PF}" || die
}

pkg_postinst() {
	optfeature "rendering of the advice as Markdown" app-misc/glow sys-apps/bat app-text/highlight
}
