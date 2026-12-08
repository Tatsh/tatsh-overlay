# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

DESCRIPTION="Track code metrics over a git repository's history in a web dashboard"
HOMEPAGE="https://github.com/asottile/git-code-debt https://pypi.org/project/git-code-debt/"
# The PyPI sdist lacks the tests.
SRC_URI="https://github.com/asottile/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-python/cfgv[${PYTHON_USEDEP}]
	dev-python/flask[${PYTHON_USEDEP}]
	dev-python/identify[${PYTHON_USEDEP}]
	dev-python/mako[${PYTHON_USEDEP}]
	dev-python/markdown-code-blocks[${PYTHON_USEDEP}]
	dev-python/pyyaml[${PYTHON_USEDEP}]
	dev-vcs/git
"
BDEPEND="
	test? (
		dev-python/pyquery[${PYTHON_USEDEP}]
	)
"

src_test() {
	# Upstream sets these through pytest-env; the tests commit to scratch repos.
	local -x GIT_AUTHOR_NAME=test GIT_COMMITTER_NAME=test
	local -x GIT_AUTHOR_EMAIL=test@example.com GIT_COMMITTER_EMAIL=test@example.com
	distutils-r1_src_test
}

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
