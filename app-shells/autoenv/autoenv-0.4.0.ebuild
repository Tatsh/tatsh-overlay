# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Directory-based environments: runs .env when you cd into a directory"
HOMEPAGE="https://github.com/hyperupcall/autoenv"
SRC_URI="https://github.com/hyperupcall/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

src_compile() {
	:
}

src_install() {
	insinto "/usr/share/${PN}"
	doins activate.sh autoenv.plugin.zsh
	dodoc CHANGELOG.md README.md
}

pkg_postinst() {
	elog "To enable autoenv, add this to your shell's startup file (~/.bashrc, ~/.zshrc):"
	elog "  source ${EROOT}/usr/share/${PN}/activate.sh"
}
