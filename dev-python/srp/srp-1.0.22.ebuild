# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..15} )

inherit distutils-r1 pypi

DESCRIPTION="Secure Remote Password protocol implementation"
HOMEPAGE="https://github.com/cocagne/pysrp https://pypi.org/project/srp/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# The ctypes implementation loads libssl.
RDEPEND="
	dev-libs/openssl:0
	dev-python/six[${PYTHON_USEDEP}]
"

src_prepare() {
	# The tests insist on a setup.py build directory and put it first on the
	# path; test the installed package instead.
	sed -i -e '/^build_dir = /,/^sys.path.insert(0, os.path.join(.build., plat_dir)  )$/d' \
		srp/test_srp.py || die
	grep -q "^build_dir" srp/test_srp.py && die "failed to remove the build directory check"
	distutils-r1_src_prepare
}

distutils_enable_tests unittest
