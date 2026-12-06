# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Interactively change the dates of multiple git commits"
HOMEPAGE="https://github.com/PotatoLabs/git-redate"
SRC_URI="https://github.com/PotatoLabs/${PN}/archive/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist mirror"

RDEPEND="dev-vcs/git"

src_install() {
	dobin "${PN}"
	dodoc README.md
}
