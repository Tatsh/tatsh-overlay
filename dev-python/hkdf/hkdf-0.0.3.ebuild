# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="HMAC-based Extract-and-Expand Key Derivation Function (HKDF, RFC 5869)"
HOMEPAGE="https://github.com/casebeer/python-hkdf https://pypi.org/project/hkdf/"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="~amd64"
