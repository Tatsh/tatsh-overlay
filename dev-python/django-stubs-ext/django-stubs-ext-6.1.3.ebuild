# Copyright 2023 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=uv-build
PYTHON_COMPAT=( python3_1{0,1,2,3,4,5} )
PYPI_VERIFY_REPO="https://github.com/typeddjango/django-stubs"

inherit distutils-r1 pypi

DESCRIPTION="Monkey-patching and extensions for django-stubs"
HOMEPAGE="https://pypi.org/project/django-stubs-ext/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="dev-python/django[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.6.0[${PYTHON_USEDEP}]"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
