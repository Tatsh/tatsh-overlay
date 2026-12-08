# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1 pypi

DESCRIPTION="Official Hex-Rays MCP server for IDA Pro"
HOMEPAGE="https://github.com/HexRaysSA/ida-mcp https://pypi.org/project/ida-mcp/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/ida-nexus-0.14.4[${PYTHON_USEDEP}]
	dev-python/packaging[${PYTHON_USEDEP}]
	>=dev-python/zeromcp-1.10.3[${PYTHON_USEDEP}]
"

python_install_all() {
	distutils-r1_python_install_all
	# IDA GUI plugin entry point and its plugin manager metadata
	insinto /usr/share/"${PN}"
	doins ida-plugin.json ida_mcp_plugin.py
}

pkg_postinst() {
	elog "To expose IDA GUI databases, link the plugin into your IDA user plugin directory:"
	elog "  ln -s ${EROOT}/usr/share/${PN}/ida_mcp_plugin.py ~/.idapro/plugins/"
	elog "Configure MCP clients to run: ida-mcp stdio"
	elog "IDA Pro 9.4 or later with idalib is required."
}

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
