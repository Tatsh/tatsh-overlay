# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1

MY_COMMIT="30fb4a1cc284f8e13e26937c62f4c5deaa5273c5"

DESCRIPTION="Bitcoin wallet password and seed recovery tool"
HOMEPAGE="https://github.com/3rdIteration/btcrecover"
SRC_URI="https://github.com/3rdIteration/btcrecover/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${MY_COMMIT}"

LICENSE="GPL-2+"
SLOT="0"
KEYWORDS="~amd64"

# coincurve/wallycore are optional C-backed secp256k1 providers (not packaged);
# btcrecover falls back to its bundled pure-Python implementation without them.
RDEPEND="
	dev-python/protobuf[${PYTHON_USEDEP}]
	dev-python/pycryptodome[${PYTHON_USEDEP}]
"

src_prepare() {
	# Drop the unpackaged optional secp256k1 backends from the wheel metadata;
	# the pure-Python fallback covers their absence.
	sed -i -e '/^\s*"coincurve/d' -e '/^\s*"wallycore/d' pyproject.toml || die
	distutils-r1_src_prepare
}
