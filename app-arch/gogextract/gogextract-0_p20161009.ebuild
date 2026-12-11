# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8
PYTHON_COMPAT=( python3_{11..14} )
inherit python-single-r1

MY_SHA="6601b32feacecd18bc12f0a4c23a063c3545a095"

DESCRIPTION="Unpack GOG Linux installers"
HOMEPAGE="https://github.com/Yepoleb/gogextract"
SRC_URI="https://github.com/Yepoleb/gogextract/archive/${MY_SHA}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${MY_SHA}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RDEPEND="${PYTHON_DEPS}"

src_install() {
	python_newscript gogextract.py gogextract
	einstalldocs
}
