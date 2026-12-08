# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

DESCRIPTION="Mount archives (tar, zip, rar, 7z and more) as read-only FUSE file systems"
HOMEPAGE="https://github.com/mxmlnkn/ratarmount https://pypi.org/project/ratarmount/"
SRC_URI="https://github.com/mxmlnkn/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# The archive backends upstream requires, as far as they are packaged
RDEPEND="
	dev-python/indexed-gzip[${PYTHON_USEDEP}]
	dev-python/libarchive-c[${PYTHON_USEDEP}]
	>=dev-python/mfusepy-3.0[${PYTHON_USEDEP}]
	dev-python/python-xz[${PYTHON_USEDEP}]
	dev-python/rarfile[${PYTHON_USEDEP}]
	>=dev-python/ratarmountcore-0.11.0[${PYTHON_USEDEP}]
	dev-python/zstandard[${PYTHON_USEDEP}]
"

EPYTEST_PLUGINS=()
# tests.py is a standalone script; core/ is dev-python/ratarmountcore.
EPYTEST_IGNORE=( core tests/tests.py )
# These mount archives, which needs /dev/fuse.
EPYTEST_DESELECT=(
	tests/test_cli.py::test_password
	tests/test_cli.py::test_password_list
	tests/test_cli.py::test_file_in_archive
	tests/test_cli.py::test_recursive_extensions_patterns
)
distutils_enable_tests pytest
