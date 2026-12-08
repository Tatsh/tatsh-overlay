# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
# The tests need nothing beyond pytest itself.
EPYTEST_PLUGINS=()
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

# Upstream is not on PyPI. This is a snapshot of the default branch after v0.2.2.
MY_COMMIT="720df9deb3ced5753bda7267a509ebc77d9cf839"

DESCRIPTION="Automates Ghidra analysis of Unity IL2CPP binaries"
HOMEPAGE="https://github.com/TeamRocketIst/il2cpp-ghidrah"
SRC_URI="https://github.com/TeamRocketIst/${PN}/archive/${MY_COMMIT}.tar.gz
	-> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${MY_COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# Runs Ghidra's analyzeHeadless with its bundled scripts; pyghidra is no longer used.
RDEPEND="dev-util/ghidra"

pkg_postinst() {
	elog "This drives other tools that are not packaged here. Put Il2CppDumper"
	elog "and Cpp2IL on PATH, and install the TurboHeader Ghidra extension, or"
	elog "the corresponding steps are skipped."
}

distutils_enable_tests pytest
