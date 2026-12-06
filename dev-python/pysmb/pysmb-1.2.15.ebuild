# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Experimental SMB/CIFS library written in Python"
HOMEPAGE="https://miketeo.net/projects/pysmb https://github.com/miketeo/pysmb"

LICENSE="ZLIB"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-python/pyasn1[${PYTHON_USEDEP}]
	dev-python/tqdm[${PYTHON_USEDEP}]
"
