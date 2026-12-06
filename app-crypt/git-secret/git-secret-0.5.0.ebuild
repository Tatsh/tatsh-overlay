# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Store private data inside a git repository, encrypted with GnuPG"
HOMEPAGE="https://github.com/sobolevn/git-secret"
SRC_URI="https://github.com/sobolevn/${PN}/archive/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	app-crypt/gnupg
	dev-vcs/git
	sys-apps/gawk
"

src_install() {
	emake PREFIX="${ED}/usr" install
	dodoc README.md
}
