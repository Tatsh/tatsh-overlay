# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Signal blocking under Linux and OS X"
HOMEPAGE="https://github.com/ossobv/pysigset"

LICENSE="LGPL-3+"
SLOT="0"
KEYWORDS="~amd64"
