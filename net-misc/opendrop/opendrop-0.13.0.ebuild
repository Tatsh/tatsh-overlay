# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Open Apple AirDrop implementation"
HOMEPAGE="https://github.com/seemoo-lab/opendrop https://pypi.org/project/opendrop/"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64"

# AirDrop runs over Apple Wireless Direct Link, which needs OWL
# (https://github.com/seemoo-lab/owl) and a Wi-Fi card in monitor mode.
RDEPEND="app-arch/libarchive
	dev-python/fleep[${PYTHON_USEDEP}]
	dev-python/ifaddr[${PYTHON_USEDEP}]
	dev-python/libarchive-c[${PYTHON_USEDEP}]
	dev-python/pillow[${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
	dev-python/requests-toolbelt[${PYTHON_USEDEP}]
	>=dev-python/zeroconf-0.24.2[${PYTHON_USEDEP}]
	dev-libs/openssl"

PATCHES=(
	"${FILESDIR}/${PN}-importlib-resources.patch"
)
