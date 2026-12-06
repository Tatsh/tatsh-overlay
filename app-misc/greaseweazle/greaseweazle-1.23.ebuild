# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
DISTUTILS_EXT=1
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1

DESCRIPTION="Tools for accessing a floppy drive at the raw flux level"
HOMEPAGE="https://github.com/keirf/greaseweazle"
SRC_URI="https://github.com/keirf/greaseweazle/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${P}"

LICENSE="Unlicense"
SLOT="0"
KEYWORDS="~amd64"

export SETUPTOOLS_SCM_PRETEND_VERSION="${PV}"

BDEPEND="
	dev-python/setuptools-scm[${PYTHON_USEDEP}]
"
RDEPEND="
	>=dev-python/bitarray-3[${PYTHON_USEDEP}]
	dev-python/crcmod[${PYTHON_USEDEP}]
	dev-python/pyserial[${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
"

src_prepare() {
	# No -Werror in ebuilds; upstream forces it for the C extension on Linux.
	# Drop only the token (deleting the whole line empties the enclosing if).
	sed -i "s/, '-Werror'//" setup.py || die
	distutils-r1_src_prepare
}
