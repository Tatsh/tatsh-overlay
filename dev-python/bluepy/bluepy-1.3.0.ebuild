# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi toolchain-funcs

DESCRIPTION="Python interface to Bluetooth Low Energy on Linux"
HOMEPAGE="https://github.com/IanHarvey/bluepy https://pypi.org/project/bluepy/"

# bluepy itself is public domain; bluepy-helper is built from bundled BlueZ
# internal sources.
LICENSE="public-domain GPL-2 LGPL-2.1+"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="dev-libs/glib:2"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_prepare() {
	distutils-r1_src_prepare
	# Respect the user's flags.
	sed -e '/^CFLAGS += -g -Wall/s/-g //' -e 's/^CFLAGS += -Os$//' -i bluepy/Makefile || die
	# Only the helper and its data are needed at run time.
	sed -e "s/'bluez-src.tgz', 'bluepy-helper.c', 'version.h', 'Makefile'//" -i setup.py || die
}

python_compile() {
	tc-export CC
	distutils-r1_python_compile
}
