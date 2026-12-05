# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYPI_PN="FindMy"
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Query Apple's Find My network for AirTags, AirPods and custom tags"
HOMEPAGE="https://docs.mikealmel.ooo/FindMy.py/ https://github.com/malmeloo/FindMy.py"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/aiohttp-3.9.5[${PYTHON_USEDEP}]
	>=dev-python/anisette-1.2.4[${PYTHON_USEDEP}]
	>=dev-python/beautifulsoup4-4.12.3[${PYTHON_USEDEP}]
	>=dev-python/bleak-3.0.2[${PYTHON_USEDEP}]
	<dev-python/bleak-3.1.0[${PYTHON_USEDEP}]
	>=dev-python/cryptography-42.0.0[${PYTHON_USEDEP}]
	>=dev-python/srp-1.0.21[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.12.2[${PYTHON_USEDEP}]
"
BDEPEND="dev-python/setuptools-scm[${PYTHON_USEDEP}]"

EPYTEST_PLUGINS=( pytest-repeat )

src_prepare() {
	# Only the top-level package is listed; find the subpackages too.
	sed -i -e 's/^packages = \["findmy"\]$/packages = { find = { include = ["findmy*"] } }/' \
		pyproject.toml || die
	distutils-r1_src_prepare
}

distutils_enable_tests pytest
