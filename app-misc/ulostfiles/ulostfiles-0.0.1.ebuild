# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8
DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )
inherit distutils-r1 pypi

DESCRIPTION="Find files in your home directory that are unlikely to be used any more"
HOMEPAGE="https://tatsh.github.io/ulostfiles/ https://github.com/Tatsh/ulostfiles https://pypi.org/project/ulostfiles/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=">=dev-python/bascom-0.2.0[${PYTHON_USEDEP}]
	>=dev-python/click-8.5.1[${PYTHON_USEDEP}]
	>=dev-python/platformdirs-4.14.9[${PYTHON_USEDEP}]
	>=dev-python/tomlkit-0.15.3[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.16.0[${PYTHON_USEDEP}]"
BDEPEND="test? ( dev-python/mock[${PYTHON_USEDEP}] )"

python_install_all() {
	distutils-r1_python_install_all
	doman "man/${PN}.1"
}

EPYTEST_PLUGINS=( pytest-mock )
distutils_enable_tests pytest
