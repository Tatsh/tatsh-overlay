# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
# ::guru has this version for python3_13 only.
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python client library for the MediaWiki API"
HOMEPAGE="https://github.com/mwclient/mwclient https://pypi.org/project/mwclient/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-python/requests[${PYTHON_USEDEP}]
	dev-python/requests-oauthlib[${PYTHON_USEDEP}]
"
BDEPEND="
	test? (
		dev-python/responses[${PYTHON_USEDEP}]
	)
"

src_test() {
	# Upstream's addopts enable pytest-cov.
	local -x PYTEST_ADDOPTS="-o addopts="
	distutils-r1_src_test
}

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
