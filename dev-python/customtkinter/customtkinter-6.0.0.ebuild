# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Modern and customizable Python UI library based on Tkinter"
HOMEPAGE="https://customtkinter.tomschimansky.com https://github.com/TomSchimansky/CustomTkinter"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-python/darkdetect[${PYTHON_USEDEP}]
	dev-python/packaging[${PYTHON_USEDEP}]
"
