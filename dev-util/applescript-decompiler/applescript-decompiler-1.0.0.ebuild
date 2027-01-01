# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..15} )

inherit distutils-r1 pypi

DESCRIPTION="Decompiler for compiled AppleScript (.scpt) files"
HOMEPAGE="https://github.com/n0kovo/applescript-decompiler https://pypi.org/project/applescript-decompiler/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="dev-python/hatch-vcs[${PYTHON_USEDEP}]"

# Tests compile their corpus with macOS osacompile and skip everything without it.
RESTRICT="test"

export SETUPTOOLS_SCM_PRETEND_VERSION="${PV}"
