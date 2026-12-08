# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYPI_NO_NORMALIZE=1
PYPI_PN="Unihandecode"
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="US-ASCII transliterations of Unicode text with CJK language support"
HOMEPAGE="https://github.com/miurahr/unihandecode https://pypi.org/project/Unihandecode/"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-python/pykakasi[${PYTHON_USEDEP}]
	dev-python/setuptools[${PYTHON_USEDEP}]
	dev-python/six[${PYTHON_USEDEP}]
"
BDEPEND="${RDEPEND}"

PATCHES=(
	"${FILESDIR}/${PN}-bz2file-python3.patch"
	"${FILESDIR}/${PN}-pykakasi-2.patch"
)

EPYTEST_PLUGINS=()
# Word spacing after pykakasi 1.x segmentation (e.g. "Dai ", "n ~...."),
# and dropping the unreadable simplified 风 instead of transliterating it.
EPYTEST_DESELECT=(
	tests/test_unihandecode.py::TestUnihandecode::test_ja
	tests/test_unihandecode.py::TestUnihandecode::test_mac_japanese_pua
)
distutils_enable_tests pytest
