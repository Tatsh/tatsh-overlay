# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{14..15} )

inherit distutils-r1

DESCRIPTION="iCloud web services library and command-line client"
HOMEPAGE="https://github.com/mandarons/icloudpy https://pypi.org/project/icloudpy/"
# The PyPI sdist lacks the test fixtures.
SRC_URI="https://github.com/mandarons/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-python/click[${PYTHON_USEDEP}]
	dev-python/keyring[${PYTHON_USEDEP}]
	dev-python/keyrings-alt[${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
	dev-python/srp[${PYTHON_USEDEP}]
	dev-python/tzlocal[${PYTHON_USEDEP}]
"

src_prepare() {
	distutils-r1_src_prepare
	# Coverage and Allure reporting options for upstream CI
	sed -i -e '/--cov/d' -e '/--alluredir/d' pytest.ini || die
}

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
