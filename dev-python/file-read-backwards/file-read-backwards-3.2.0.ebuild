# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Memory-efficient reading of a file line by line from the end"
HOMEPAGE="https://github.com/RobinNil/file_read_backwards https://pypi.org/project/file-read-backwards/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

EPYTEST_PLUGINS=( pytest-mock )
distutils_enable_tests pytest
