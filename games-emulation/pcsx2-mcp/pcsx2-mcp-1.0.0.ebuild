# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo

DESCRIPTION="MCP server for debugging PS2 games in PCSX2 from an AI assistant"
HOMEPAGE="https://github.com/hkmodd/PCSX2-MCP"
SRC_URI="https://github.com/hkmodd/PCSX2-MCP/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-node_modules.tar.xz"
S="${WORKDIR}/PCSX2-MCP-${PV}/pcsx2-mcp-server"

LICENSE="GPL-3"
# Bundled runtime Node.js modules.
LICENSE+=" BSD BSD-2 ISC MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="net-libs/nodejs"
BDEPEND="net-libs/nodejs[npm]"

src_compile() {
	edo node node_modules/typescript/bin/tsc
	# Drop the TypeScript toolchain before installing node_modules.
	edo npm prune --omit=dev --offline --no-audit --no-fund
}

src_install() {
	local app
	app="/usr/$(get_libdir)/${PN}"

	find dist \( -name '*.d.ts' -o -name '*.map' \) -delete || die
	insinto "${app}"
	doins -r dist node_modules package.json
	fperms +x "${app}/dist/index.js"
	dosym -r "${app}/dist/index.js" /usr/bin/pcsx2-mcp

	# The DebugServer has to be compiled into PCSX2; ship its sources for that.
	dodoc ../README.md ../pcsx2-plugin/DebugServer.{cpp,h}
}

pkg_postinst() {
	elog "Without the DebugServer built into PCSX2, ${PN} falls back to PINE IPC"
	elog "(memory access and save states). Enable PINE in PCSX2 under"
	elog "Settings > Advanced > PINE Settings (default slot 28011)."
}
