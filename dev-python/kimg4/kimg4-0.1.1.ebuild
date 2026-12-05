# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Pure-Python library for parsing and decrypting Apple's IMG4 format"
HOMEPAGE="https://github.com/kritantadev/kimg4 https://pypi.org/project/kimg4/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="dev-python/pyaes[${PYTHON_USEDEP}]"
