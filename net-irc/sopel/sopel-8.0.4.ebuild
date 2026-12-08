# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

DESCRIPTION="Simple, easy-to-extend IRC bot"
HOMEPAGE="https://sopel.chat/ https://github.com/sopel-irc/sopel"
# The PyPI sdist lacks the tests.
SRC_URI="https://github.com/sopel-irc/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="EFL-2"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	<dev-python/dnspython-3[${PYTHON_USEDEP}]
	>=dev-python/importlib-metadata-3.6[${PYTHON_USEDEP}]
	>=dev-python/packaging-23.2[${PYTHON_USEDEP}]
	dev-python/pytz[${PYTHON_USEDEP}]
	>=dev-python/requests-2.24.0[${PYTHON_USEDEP}]
	>=dev-python/sqlalchemy-1.4[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.4[${PYTHON_USEDEP}]
	>=dev-python/xmltodict-0.12[${PYTHON_USEDEP}]
"
# sopel-help depends on sopel in turn.
PDEPEND=">=dev-python/sopel-help-0.4.0[${PYTHON_USEDEP}]"

# Engine.execute is gone in SQLAlchemy 2.0; upstream still pins <1.5.
PATCHES=( "${FILESDIR}/${PN}-sqlalchemy-2.patch" )

src_test() {
	# The configfactory/botfactory fixtures come from Sopel's own pytest plugin.
	local -x PYTEST_PLUGINS=sopel.tests.pytest_plugin
	# Skip the plugin examples that query live web services.
	local -x PYTEST_ADDOPTS=--offline
	distutils-r1_src_test
}

EPYTEST_PLUGINS=( requests-mock )
# Queries the live Wiktionary without being marked online.
EPYTEST_DESELECT=(
	sopel/builtins/wiktionary.py::test_example_wiktionary_0
)
distutils_enable_tests pytest
