# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Pure Python implementation of common hash algorithms"
HOMEPAGE="https://github.com/sr-murthy/hashbase https://pypi.org/project/hashbase/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# test_cases.json is not shipped in the sdist, so this data-driven test cannot run.
EPYTEST_DESELECT=(
	"tests/test_hash_functions.py::TestHashFunctions::test_hash_functions"
)

python_install() {
	distutils-r1_python_install
	# Upstream's flat layout makes setuptools auto-discover tests/ as a
	# top-level package; drop it so it is not installed into site-packages.
	rm -r "${D}$(python_get_sitedir)/tests" || die
}

distutils_enable_tests pytest
