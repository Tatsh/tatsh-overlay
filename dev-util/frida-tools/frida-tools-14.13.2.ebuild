# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=meson-python
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Frida CLI tools"
HOMEPAGE="https://github.com/frida/frida-tools"
# npm cache for the agents, bridges and apps, which the build installs and compiles with npm.
SRC_URI+=" https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-node_modules.tar.xz"

LICENSE="wxWinLL-3.1"
SLOT="0"

KEYWORDS="~amd64"

DEPEND="${PYTHON_DEPS}"
RDEPEND="${DEPEND}
	>=virtual/frida-17.26.0[${PYTHON_USEDEP}]
	>=dev-python/colorama-0.2.7[${PYTHON_USEDEP}]
	>=dev-python/prompt-toolkit-3.0.3[${PYTHON_USEDEP}] <dev-python/prompt-toolkit-4.0.0
	>=dev-python/pygments-2.0.2[${PYTHON_USEDEP}]
	dev-python/websockets[${PYTHON_USEDEP}]"

RESTRICT="test"
BDEPEND="net-libs/nodejs[npm]"

src_configure() {
	# The build runs npm install for each JavaScript project; serve it from the shipped cache,
	# which also holds the prebuilt frida Node binding that frida-compile loads.
	export npm_config_cache="${WORKDIR}/${P}/npm-cache" npm_config_offline=true
	export npm_config_audit=false npm_config_fund=false npm_config_update_notifier=false
	distutils-r1_src_configure
}
