# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pdm-backend
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Pythonic command line arguments parser, actively maintained fork of docopt"
HOMEPAGE="https://github.com/jazzband/docopt-ng https://pypi.org/project/docopt-ng/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
