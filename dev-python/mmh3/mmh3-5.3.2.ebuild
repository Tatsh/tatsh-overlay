# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Python extension for MurmurHash (MurmurHash3)"
HOMEPAGE="https://github.com/hajimes/mmh3 https://pypi.org/project/mmh3/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# These modules do `from helper import ...`, but helper.py is not shipped in the
# PyPI sdist (only in the git repo), so they cannot be collected.
EPYTEST_IGNORE=(
	tests/test_mmh3.py
	tests/test_mmh3_hasher.py
)

distutils_enable_tests pytest
