# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Python bindings for the libimagequant image quantization library"
HOMEPAGE="https://github.com/RoadrunnerWMC/libimagequant-python https://pypi.org/project/libimagequant/"

# GPL-3+: the Python bindings are GPLv3, the bundled libimagequant C sources are
# GPL v3 or later.
LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="dev-python/cffi[${PYTHON_USEDEP}]"
DEPEND="${RDEPEND}"
BDEPEND="dev-python/cffi[${PYTHON_USEDEP}]"
