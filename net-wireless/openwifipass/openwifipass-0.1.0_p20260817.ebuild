# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

SHA="5519de5e6a8aee7c63e8be3ec66351259484dd40"

DESCRIPTION="Open implementation of Apple's Wi-Fi Password Sharing protocol"
HOMEPAGE="https://github.com/seemoo-lab/openwifipass"
SRC_URI="https://github.com/seemoo-lab/${PN}/archive/${SHA}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${SHA}"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="dev-python/bluepy[${PYTHON_USEDEP}]
	dev-python/cryptography[${PYTHON_USEDEP}]
	dev-python/hkdf[${PYTHON_USEDEP}]
	dev-python/pycryptodome[${PYTHON_USEDEP}]"

PATCHES=(
	# pycryptodome provides the same cipher as pycryptodomex, under Crypto.
	"${FILESDIR}/${PN}-pycryptodome.patch"
)

src_prepare() {
	distutils-r1_src_prepare
	# Do not install the tests as a top-level package.
	sed -e 's/find_packages(exclude=\["docs"\])/find_packages(exclude=["docs", "tests", "tests.*"])/' \
		-i setup.py || die
}

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
