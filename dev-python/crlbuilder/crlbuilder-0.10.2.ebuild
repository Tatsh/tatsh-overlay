# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Creates and signs X.509 certificate revocation lists"
HOMEPAGE="https://github.com/wbond/crlbuilder"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
# Tests need asn1crypto and oscrypto imported; run them after merge.
RESTRICT="test"

RDEPEND="
	dev-python/asn1crypto[${PYTHON_USEDEP}]
	dev-python/oscrypto[${PYTHON_USEDEP}]
"
