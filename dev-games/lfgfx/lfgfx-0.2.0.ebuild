# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..14} )

inherit python-single-r1

DESCRIPTION="Convert images to and from N64 graphics formats"
HOMEPAGE="https://github.com/ethteck/lfgfx"
SRC_URI="https://github.com/ethteck/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

# shellcheck disable=SC2016
RDEPEND="${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-python/pygfxd[${PYTHON_USEDEP}]
		dev-python/sty[${PYTHON_USEDEP}]
	')"

src_install() {
	exeinto "/usr/share/${PN}"
	doexe lfgfx.py
	python_fix_shebang "${ED}/usr/share/${PN}/lfgfx.py"
	dosym -r "/usr/share/${PN}/lfgfx.py" "/usr/bin/${PN}"
	dodoc README.md CHANGELOG.md
}
