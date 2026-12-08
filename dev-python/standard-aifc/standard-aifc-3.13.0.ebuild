# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
# Only needed where the module is gone from the standard library
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Backport of the aifc module removed from the Python 3.13 standard library"
HOMEPAGE="https://github.com/youknowone/python-deadlib https://pypi.org/project/standard-aifc/"

LICENSE="PSF-2"
SLOT="0"
KEYWORDS="~amd64"
# The tests import CPython's test.support, which Gentoo does not install.
RESTRICT="test"

RDEPEND="
	dev-python/audioop-lts[${PYTHON_USEDEP}]
	dev-python/standard-chunk[${PYTHON_USEDEP}]
"
