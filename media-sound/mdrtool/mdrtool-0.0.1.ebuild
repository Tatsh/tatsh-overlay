# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8
DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )
inherit distutils-r1 pypi

DESCRIPTION="Control Sony headphones from CLI and the web browser"
HOMEPAGE="https://tatsh.github.io/mdrtool/ https://github.com/Tatsh/mdrtool https://pypi.org/project/mdrtool/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=">=dev-python/bascom-0.2.0[${PYTHON_USEDEP}]
	>=dev-python/click-8.5.1[${PYTHON_USEDEP}]
	>=dev-python/defusedxml-0.7.1[${PYTHON_USEDEP}]
	>=dev-python/jeepney-0.9.0[${PYTHON_USEDEP}]
	>=dev-python/niquests-3.21.5[${PYTHON_USEDEP}]
	>=dev-python/niquests-cache-0.2.4[${PYTHON_USEDEP}]
	>=dev-python/platformdirs-4.14.9[${PYTHON_USEDEP}]
	>=dev-python/pycryptodome-4.7.0[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.16.0[${PYTHON_USEDEP}]"
BDEPEND="test? ( dev-python/mock[${PYTHON_USEDEP}] )"

EPYTEST_PLUGINS=( pytest-asyncio pytest-mock )

src_install() {
	distutils-r1_src_install
	doman "man/${PN}.1"
}

distutils_enable_tests pytest
