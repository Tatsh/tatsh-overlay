# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1

DESCRIPTION="Pythonic WebAuthn"
HOMEPAGE="https://github.com/duo-labs/py_webauthn https://pypi.org/project/webauthn/"
# The sdist lacks tests/helpers.
SRC_URI="https://github.com/duo-labs/py_webauthn/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/py_webauthn-${PV}"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=">=dev-python/cbor2-6.1.2[${PYTHON_USEDEP}]
	>=dev-python/cryptography-49.0.0[${PYTHON_USEDEP}]
	>=dev-python/pyasn1-0.6.2[${PYTHON_USEDEP}]
	>=dev-python/pyasn1-modules-0.4.2[${PYTHON_USEDEP}]
	>=dev-python/pyopenssl-26.3.0[${PYTHON_USEDEP}]"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
