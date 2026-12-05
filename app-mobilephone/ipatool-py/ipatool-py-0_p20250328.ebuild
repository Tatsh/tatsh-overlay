# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )

inherit python-single-r1

SHA="d4ff581f110d184229aa92477a5e3b4e81099b9a"

DESCRIPTION="Look up, purchase and download iOS app IPAs from the App Store"
HOMEPAGE="https://github.com/NyaMisty/ipatool-py"
SRC_URI="https://github.com/NyaMisty/${PN}/archive/${SHA}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${SHA}"

# No licence is given.
LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"
RESTRICT="bindist mirror"

# shellcheck disable=SC2016
RDEPEND="${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-python/requests[${PYTHON_USEDEP}]
		dev-python/rich[${PYTHON_USEDEP}]
		dev-python/urllib3[${PYTHON_USEDEP}]
	')"

src_install() {
	# Its package is called "reqs", so it stays next to the script.
	insinto "/usr/share/${PN}"
	doins -r reqs
	exeinto "/usr/share/${PN}"
	doexe main.py
	python_fix_shebang "${ED}/usr/share/${PN}/main.py"
	dosym -r "/usr/share/${PN}/main.py" "/usr/bin/${PN}"
	dodoc README.md
}
