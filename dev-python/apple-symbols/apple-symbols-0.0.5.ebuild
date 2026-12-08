# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYPI_VERIFY_REPO=https://github.com/doronz88/apple-symbols
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Symbolicate Apple device addresses using DeviceSupport symbols and kernelcaches"
HOMEPAGE="https://github.com/doronz88/apple-symbols https://pypi.org/project/apple-symbols/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/bytestruct-0.2.0[${PYTHON_USEDEP}]
	>=dev-python/symbolicator-server-0.6.0[${PYTHON_USEDEP}]
"
BDEPEND="dev-python/setuptools-scm[${PYTHON_USEDEP}]"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
