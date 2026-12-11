# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )
PYPI_NO_NORMALIZE=1
inherit distutils-r1 pypi

DESCRIPTION="Clean up git branches that have been merged into master"
HOMEPAGE="https://github.com/arc90/git-sweep https://pypi.org/project/git-sweep/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="dev-python/gitpython[${PYTHON_USEDEP}]
	dev-vcs/git"

# Tests import contextlib.nested, which Python 3 removed.
RESTRICT="test"
