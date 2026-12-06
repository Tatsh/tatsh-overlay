# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit desktop distutils-r1

DESCRIPTION="Wii U gamepad simulator"
HOMEPAGE="https://github.com/opencma/drc-sim"
SRC_URI="https://github.com/opencma/drc-sim/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${P}"

LICENSE="GPL-2+"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-python/netifaces[${PYTHON_USEDEP}]
	dev-python/pexpect[${PYTHON_USEDEP}]
"

PATCHES=( "${FILESDIR}/${PN}-py3.8-linux-distribution.patch" )

src_prepare() {
	default
	# data_files uses relative paths that land in a bogus /usr/resources and
	# absolute paths that land under site-packages/usr; drop it and install the
	# resources and freedesktop files from the ebuild instead.
	perl -0777 -pi -e 's/\n\s*data_files=\[.*?\n\s*\],//s' setup.py || die
}

python_install() {
	distutils-r1_python_install
	# resource.py resolves resources as a sibling of the installed src package,
	# i.e. <site-packages>/resources, so install the tree there per impl.
	python_domodule resources
}

src_install() {
	distutils-r1_src_install
	domenu resources/bin/drcsimbackend.desktop
	newicon -s 512 resources/image/drcsimbackend.png drcsimbackend.png
}

distutils_enable_tests pytest
