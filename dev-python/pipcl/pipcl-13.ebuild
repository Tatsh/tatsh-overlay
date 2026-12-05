# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=standalone
PYTHON_COMPAT=( python3_{11..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python packaging operations, including PEP 517 backend for PyMuPDF"
HOMEPAGE="https://github.com/ArtifexSoftware/pipcl https://pypi.org/project/pipcl/"

LICENSE="AGPL-3"
SLOT="0"
KEYWORDS="~amd64"
# The tests pip install swig, pylint and pipcl itself from the network.
RESTRICT="test"

RDEPEND="
	dev-python/packaging[${PYTHON_USEDEP}]
	dev-python/pip[${PYTHON_USEDEP}]
"
BDEPEND="dev-python/packaging[${PYTHON_USEDEP}]"
