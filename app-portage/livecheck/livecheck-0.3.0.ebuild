# Copyright 2023 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..15} )

PYPI_VERIFY_REPO="https://github.com/Tatsh/livecheck"

inherit distutils-r1 pypi

DESCRIPTION="Tool to update ebuilds"
HOMEPAGE="https://pypi.org/project/livecheck/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=">=dev-python/anyio-4.16.0[${PYTHON_USEDEP}]
	>=dev-python/bascom-0.2.0[${PYTHON_USEDEP}]
	>=dev-python/beautifulsoup4-4.15.0[${PYTHON_USEDEP}]
	>=dev-python/click-8.5.1[${PYTHON_USEDEP}]
	>=dev-python/defusedxml-0.7.1[${PYTHON_USEDEP}]
	>=dev-python/html5lib-1.1[${PYTHON_USEDEP}]
	>=dev-python/keyring-25.7.0[${PYTHON_USEDEP}]
	>=dev-python/niquests-3.21.3[${PYTHON_USEDEP}]
	>=dev-python/niquests-cache-0.2.4[${PYTHON_USEDEP}]
	>=dev-python/platformdirs-4.14.7[${PYTHON_USEDEP}]
	>=sys-apps/portage-3.0.83
	>=dev-python/tomlkit-0.15.2[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.16.0[${PYTHON_USEDEP}]"
DEPEND="${RDEPEND}"
BDEPEND="
	test? (
		>=dev-python/mock-5.2.0[${PYTHON_USEDEP}]
		>=dev-python/niquests-mock-0.5.1[${PYTHON_USEDEP}]
	)
"

EPYTEST_PLUGINS=( pytest-asyncio pytest-mock )
distutils_enable_tests pytest
