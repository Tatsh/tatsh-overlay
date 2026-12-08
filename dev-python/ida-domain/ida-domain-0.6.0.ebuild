# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Pythonic domain API over IDA Pro's database, for IDAPython and idalib"
HOMEPAGE="https://ida-domain.docs.hex-rays.com/ https://github.com/HexRaysSA/ida-domain"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
# The tests open databases through idalib, which needs an IDA Pro installation.
RESTRICT="test"

RDEPEND="
	>=dev-python/idapro-0.0.10[${PYTHON_USEDEP}]
	dev-python/packaging[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.14.0[${PYTHON_USEDEP}]
"
