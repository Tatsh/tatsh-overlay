# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="ctypes bindings for libfuse 2 and 3 (maintained fusepy fork)"
HOMEPAGE="https://github.com/mxmlnkn/mfusepy https://pypi.org/project/mfusepy/"

LICENSE="ISC"
SLOT="0"
KEYWORDS="~amd64"

# Loaded through ctypes; libfuse 2 is preferred when both are installed.
RDEPEND="
	|| (
		sys-fs/fuse:3
		sys-fs/fuse:0
	)
"

EPYTEST_PLUGINS=()
# These mount the example file systems, which needs /dev/fuse.
EPYTEST_IGNORE=( tests/test_examples.py )
distutils_enable_tests pytest
