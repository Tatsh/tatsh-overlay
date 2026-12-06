# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=poetry-core
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="String styling for your terminal (ANSI colors and effects)"
HOMEPAGE="https://sty.mewo.dev/ https://github.com/feluxe/sty"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
