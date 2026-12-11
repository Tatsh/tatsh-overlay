# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )
PYPI_NO_NORMALIZE=1
inherit distutils-r1 pypi shell-completion

DESCRIPTION="Incremental merge for git"
HOMEPAGE="https://github.com/mhagger/git-imerge https://pypi.org/project/git-imerge/"

LICENSE="GPL-2+"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="dev-vcs/git"

PATCHES=( "${FILESDIR}/${PN}-no-pkgconfig-completions.patch" )

python_install_all() {
	distutils-r1_python_install_all
	dobashcomp completions/git-imerge
}
