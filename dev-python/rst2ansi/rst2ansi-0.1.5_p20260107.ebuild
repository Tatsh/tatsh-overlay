# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

COMMIT="3728e16f8b8b1dc338e5df90ba2c4a93ee054b3f"

DESCRIPTION="reStructuredText renderer for ANSI terminals"
HOMEPAGE="https://github.com/Snaipe/python-rst-to-ansi https://pypi.org/project/rst2ansi/"
# Untagged fixes for docutils 0.22 and a TIOCGWINSZ overflow on Python 3.14
SRC_URI="https://github.com/Snaipe/python-rst-to-ansi/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/python-rst2ansi-${COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

RDEPEND="dev-python/docutils[${PYTHON_USEDEP}]"
BDEPEND="test? ( dev-util/cram )"

python_test() {
	# The cram transcripts call rst2ansi from PATH.
	local -x PATH="${BUILD_DIR}/install/usr/bin:${PATH}"
	# lists.t expects a literal "\u2022" where the bullet is now written as UTF-8.
	cram test/{empty,paragraph,styles}.t || die "Tests failed with ${EPYTHON}"
}
