# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit shell-completion

DESCRIPTION="Bash completion for VirtualBox's VBoxManage command"
HOMEPAGE="https://github.com/gryf/vboxmanage-bash-completion"
SRC_URI="https://github.com/gryf/${PN}/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="app-shells/bash-completion"

src_install() {
	newbashcomp VBoxManage VBoxManage
	bashcomp_alias VBoxManage vboxmanage
	dodoc README.rst
}
