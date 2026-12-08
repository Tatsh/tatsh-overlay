# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=uv-build
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Archive MediaWiki wikis (XML dumps and images), the Python 3 WikiTeam"
HOMEPAGE="https://github.com/saveweb/wikiteam3 https://pypi.org/project/wikiteam3/"
# The PyPI sdist lacks the tests.
SRC_URI="https://github.com/saveweb/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/file-read-backwards-3.1.0[${PYTHON_USEDEP}]
	>=dev-python/filetype-1.2.0[${PYTHON_USEDEP}]
	>=dev-python/internetarchive-5.7.1[${PYTHON_USEDEP}]
	>=dev-python/lxml-6.0.2[${PYTHON_USEDEP}]
	>=dev-python/mwclient-0.11.0[${PYTHON_USEDEP}]
	>=dev-python/python-slugify-8.0.4[${PYTHON_USEDEP}]
	>=dev-python/requests-2.32.3[${PYTHON_USEDEP}]
"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
