# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

DESCRIPTION="Markdown renderer with syntax-highlighted code blocks via pygments"
HOMEPAGE="https://github.com/asottile/markdown-code-blocks https://pypi.org/project/markdown-code-blocks/"
# The PyPI sdist lacks the tests.
SRC_URI="https://github.com/asottile/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/mistune-3[${PYTHON_USEDEP}]
	dev-python/pygments[${PYTHON_USEDEP}]
"

EPYTEST_PLUGINS=()
# Pygments 2.21 no longer escapes quotes in text nodes (" vs &quot;).
EPYTEST_DESELECT=(
	tests/markdown_code_blocks_test.py::test_highlight_python
)
distutils_enable_tests pytest
