# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Tool for analyzing iOS .ipa files"
HOMEPAGE="https://github.com/Andres9890/ipachecker https://pypi.org/project/ipachecker/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/docopt-ng-0.9.0[${PYTHON_USEDEP}]
	>=dev-python/macholib-1.16.3[${PYTHON_USEDEP}]
	>=dev-python/rich-14.1.0[${PYTHON_USEDEP}]
"
