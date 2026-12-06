# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Manage and switch between versions of Lua, LuaJIT and Luarocks"
HOMEPAGE="https://github.com/DhavalKapil/luaver"
SRC_URI="https://github.com/DhavalKapil/${PN}/archive/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

src_install() {
	dobin "${PN}"
	insinto /usr/share/bash-completion/completions
	newins completions/luaver.bash "${PN}"
	dodoc README.md
}
