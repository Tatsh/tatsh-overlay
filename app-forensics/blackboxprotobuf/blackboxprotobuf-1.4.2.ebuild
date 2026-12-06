# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=poetry
PYTHON_COMPAT=( python3_{11..14} )
PYPI_PN="bbpb"

inherit distutils-r1 pypi

DESCRIPTION="Tools for working with encoded protobuf without a type definition"
HOMEPAGE="https://github.com/nccgroup/blackboxprotobuf"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-python/six[${PYTHON_USEDEP}]
"
