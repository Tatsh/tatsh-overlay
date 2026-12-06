# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Python graph (network) package for creating and manipulating graphs"
HOMEPAGE="https://altgraph.readthedocs.io/ https://github.com/ronaldoussoren/altgraph"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
