# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Recall what you did on the last working day"
HOMEPAGE="https://github.com/nilbuild/git-standup"
SRC_URI="https://github.com/nilbuild/${PN}/archive/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="dev-vcs/git"

src_install() {
	dobin "${PN}"
	dodoc README.md
}
