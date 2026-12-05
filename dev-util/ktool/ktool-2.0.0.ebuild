# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=poetry
PYPI_PN="k2l"
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Cross-platform toolkit for Mach-O and Objective-C analysis and editing"
HOMEPAGE="https://github.com/0cyn/ktool https://pypi.org/project/k2l/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="dev-python/kimg4[${PYTHON_USEDEP}]
	dev-python/packaging[${PYTHON_USEDEP}]
	dev-python/pyaes[${PYTHON_USEDEP}]
	dev-python/pygments[${PYTHON_USEDEP}]"

PATCHES=(
	"${FILESDIR}/${PN}-importlib-metadata.patch"
)
