# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python bindings for GitHub's cmark-gfm Markdown parser"
HOMEPAGE="https://github.com/theacodes/cmarkgfm https://pypi.org/project/cmarkgfm/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# Same version as the copy bundled in third_party/
DEPEND="~app-text/cmark-gfm-0.29.0.13"
RDEPEND="${DEPEND}
	>=dev-python/cffi-2.0.0[${PYTHON_USEDEP}]
"
BDEPEND=">=dev-python/cffi-2.0.0[${PYTHON_USEDEP}]"

PATCHES=( "${FILESDIR}/${PN}-system-libcmark.patch" )

src_prepare() {
	distutils-r1_src_prepare
	rm -r third_party generated || die
}

src_configure() {
	export CMARKGFM_USE_SYSTEM_LIBCMARK=1
	distutils-r1_src_configure
}

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
