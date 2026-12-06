# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Library for creating and signing X.509 certificate signing requests"
HOMEPAGE="https://github.com/wbond/csrbuilder"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/asn1crypto-0.18.1[${PYTHON_USEDEP}]
	>=dev-python/oscrypto-0.16.1[${PYTHON_USEDEP}]
"
