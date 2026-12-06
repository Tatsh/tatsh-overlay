# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Python wrapper around the Crunch DXTc texture decompressor"
HOMEPAGE="https://github.com/HearthSim/decrunch"

LICENSE="ZLIB"
SLOT="0"
KEYWORDS="~amd64"
