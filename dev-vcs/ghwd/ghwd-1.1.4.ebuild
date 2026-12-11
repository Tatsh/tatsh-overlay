# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Open the web page for the current git branch and directory"
HOMEPAGE="https://github.com/github-modules/ghwd"
SRC_URI="https://github.com/github-modules/ghwd/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="ISC"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="dev-vcs/git
	x11-misc/xdg-utils"

src_install() {
	dobin bin/ghwd
	einstalldocs
}
