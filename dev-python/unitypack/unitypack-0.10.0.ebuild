# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1

DESCRIPTION="Python implementation of the .unity3d format"
HOMEPAGE="https://github.com/HearthSim/UnityPack"
SRC_URI="https://github.com/HearthSim/UnityPack/archive/${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/UnityPack-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-python/decrunch[${PYTHON_USEDEP}]
	dev-python/fsb5[${PYTHON_USEDEP}]
	dev-python/lz4[${PYTHON_USEDEP}]
	dev-python/pillow[${PYTHON_USEDEP}]
"
