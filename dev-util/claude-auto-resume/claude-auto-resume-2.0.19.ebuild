# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Automatically resume Claude Code sessions when usage limits reset"
HOMEPAGE="https://github.com/terryso/claude-auto-resume"
SRC_URI="https://github.com/terryso/${PN}/archive/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

src_compile() { :; }

src_install() {
	newbin "${PN}.sh" "${PN}"
	dodoc README.md
}
