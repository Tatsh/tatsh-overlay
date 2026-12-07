# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Pure Python CRC calculation library"
HOMEPAGE="https://github.com/Nicoretti/crc https://pypi.org/project/crc/"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"
