# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

COMMIT="15c9fac58a73c6f780257c81664a03b52d941f9d"

DESCRIPTION="Lua language server with diagnostics, completion and refactoring"
HOMEPAGE="https://github.com/Tencent/LuaHelper"
SRC_URI="https://github.com/Tencent/LuaHelper/archive/${COMMIT}.tar.gz -> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"
S="${WORKDIR}/LuaHelper-${COMMIT}/luahelper-lsp"

LICENSE="BSD MIT"
SLOT="0"
KEYWORDS="~amd64"

src_unpack() {
	go-module_src_unpack
	# The vendor archive is laid out for ${P}/vendor.
	mv "${WORKDIR}/${P}/vendor" "${S}/vendor" || die
}

src_compile() {
	ego build -o "${PN}" .
}

src_test() {
	ego test ./...
}

src_install() {
	dobin "${PN}"
	# Lua standard library annotations; point the client's plugin path at
	# /usr/share/luahelper to use them.
	insinto /usr/share/"${PN}"/server
	doins -r ../luahelper-vscode/server/meta
	dodoc ../README.md ../CHANGELOG
}
