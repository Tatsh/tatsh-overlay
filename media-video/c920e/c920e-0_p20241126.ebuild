# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )

inherit python-single-r1

COMMIT="8d565305cacc7756c41a73e08ce23ee464fc1afb"

DESCRIPTION="Enable or disable the microphone on Logitech C920e and C925e webcams"
HOMEPAGE="https://github.com/MavChtz/C920e"
SRC_URI="https://github.com/MavChtz/C920e/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/C920e-${COMMIT}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

# shellcheck disable=SC2016
RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/pyusb-1.0[${PYTHON_USEDEP}]
	')
"

src_install() {
	python_newscript C920e.py "${PN}"
	einstalldocs
}
