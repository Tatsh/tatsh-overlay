# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

DESCRIPTION="Help plugin for the Sopel IRC bot"
HOMEPAGE="https://github.com/sopel-irc/sopel-help https://pypi.org/project/sopel-help/"
SRC_URI="https://github.com/sopel-irc/${PN}/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="EFL-2"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=net-irc/sopel-7.1[${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
"

src_test() {
	# Sopel's fixtures come from its own pytest plugin.
	local -x PYTEST_PLUGINS=sopel.tests.pytest_plugin
	distutils-r1_src_test
}

EPYTEST_PLUGINS=( requests-mock )
# These patch sopel.config.types.get_input, which Sopel 8 no longer has.
EPYTEST_DESELECT=(
	tests/test_integrations.py::test_configure
	tests/test_integrations.py::test_configure_channel
	tests/test_integrations.py::test_configure_local
	tests/test_integrations.py::test_configure_local_default
)
distutils_enable_tests pytest
