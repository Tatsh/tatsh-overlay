# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Display tabular data as ASCII tables (fork of PrettyTable)"
HOMEPAGE="https://github.com/platomav/PLTable https://pypi.org/project/PLTable/"
SRC_URI="$(pypi_sdist_url --no-normalize PLTable)"
S="${WORKDIR}/PLTable-${PV}"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"
