# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="CMake package retrieval"
HOMEPAGE="https://github.com/pfultz2/cget"

LICENSE="Boost-1.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/click-6.6[${PYTHON_USEDEP}]
	>=dev-python/rich-12.6.0[${PYTHON_USEDEP}]
	>=dev-python/six-1.10[${PYTHON_USEDEP}]
"
