# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1

DESCRIPTION="Diagnose late-stage MIPS decompilation mismatches"
HOMEPAGE="https://github.com/akratch/n64-decomp-workbench"
SRC_URI="https://github.com/akratch/n64-decomp-workbench/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${P}"

LICENSE="CC0-1.0"
SLOT="0"
KEYWORDS="~amd64"

distutils_enable_tests pytest
