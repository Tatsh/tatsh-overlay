# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..15} )

inherit distutils-r1

# PyPI only has a wheel of 0.3.0. This commit is 0.3.0 plus fixes to the
# exception classes; the repository has no tags.
MY_COMMIT="bb5407e87aabbac9e8baef5a6726b03f72afca16"

DESCRIPTION="Remote PlantUML diagram rendering client"
HOMEPAGE="https://github.com/dougn/python-plantuml"
SRC_URI="https://github.com/dougn/python-plantuml/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/python-plantuml-${MY_COMMIT}"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-python/httplib2[${PYTHON_USEDEP}]
	dev-python/six[${PYTHON_USEDEP}]
"

src_prepare() {
	# setup.py imports the module, and with it httplib2, for its metadata.
	sed -i -e "s/^from plantuml import .*/__author__ = __email__ = None; __version_string__ = '${PV%_p*}'/" \
		setup.py || die
	sed -i -e 's/^description-file/description_file/' setup.cfg || die
	distutils-r1_src_prepare
}
