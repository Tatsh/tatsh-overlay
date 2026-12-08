# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

DESCRIPTION="Convert WAV or AIFF audio to vector graphics (SVG, PostScript or CSV)"
HOMEPAGE="https://github.com/cristoper/wav2vec https://pypi.org/project/wav2vec/"
# The PyPI sdist lacks README.adoc, which setup.py reads.
SRC_URI="https://github.com/cristoper/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="WTFPL-2"
SLOT="0"
KEYWORDS="~amd64"

# aifc, chunk and sndhdr left the standard library in Python 3.13.
# shellcheck disable=SC2016
RDEPEND="
	$(python_gen_cond_dep '
		dev-python/standard-aifc[${PYTHON_USEDEP}]
		dev-python/standard-chunk[${PYTHON_USEDEP}]
		dev-python/standard-sndhdr[${PYTHON_USEDEP}]
	' python3_{13..15})
"

src_test() {
	# testformatter.py and testwavedecoder.py miss pytest's test_*.py pattern.
	local -x PYTEST_ADDOPTS="-o python_files=test*.py"
	distutils-r1_src_test
}

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
