# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Anisette data provider for Apple services, using emulated Android libraries"
HOMEPAGE="https://github.com/malmeloo/Anisette.py https://pypi.org/project/anisette/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
# The tests download Apple's Android libraries.
RESTRICT="test"

RDEPEND="
	>=dev-python/certifi-2025.1.31[${PYTHON_USEDEP}]
	>=dev-python/pyelftools-0.31[${PYTHON_USEDEP}]
	dev-python/rich[${PYTHON_USEDEP}]
	dev-python/typer[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.12.2[${PYTHON_USEDEP}]
	>=dev-python/urllib3-2.3.0[${PYTHON_USEDEP}]
	>=dev-util/unicorn-2.1.1[python,${PYTHON_USEDEP}]
"
BDEPEND="dev-python/setuptools-scm[${PYTHON_USEDEP}]"

src_prepare() {
	# The fs (PyFilesystem2) requirement is stale; anisette has its own
	# virtual file system and never imports it.
	sed -i -e '/"fs>=/d' pyproject.toml || die
	distutils-r1_src_prepare
}
