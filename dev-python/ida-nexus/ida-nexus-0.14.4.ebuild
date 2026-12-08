# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Broker that shares open IDA Pro databases between IDA, idalib and tools"
HOMEPAGE="https://github.com/HexRaysSA/ida-nexus https://pypi.org/project/ida-nexus/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=">=dev-python/ida-domain-0.5.1[${PYTHON_USEDEP}]"

python_install_all() {
	distutils-r1_python_install_all
	# IDA GUI plugin entry point and its plugin manager metadata
	insinto /usr/share/"${PN}"
	doins ida-plugin.json ida_nexus_plugin.py
}

pkg_postinst() {
	elog "To load the IDA GUI plugin, link it into your IDA user plugin directory:"
	elog "  ln -s ${EROOT}/usr/share/${PN}/ida_nexus_plugin.py ~/.idapro/plugins/"
	elog "IDA Pro 9.4 or later with idalib is required."
}

EPYTEST_PLUGINS=()
# test_idalib_e2e.py drives a real IDA Pro installation; the other two import
# release scripts that are not in the sdist.
EPYTEST_IGNORE=(
	tests/test_bump_version.py
	tests/test_idalib_e2e.py
	tests/test_suggest.py
)
distutils_enable_tests pytest
