# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..14} )

inherit python-single-r1

DESCRIPTION="Download PS1 and PS2 game covers"
HOMEPAGE="https://github.com/xlenore/pscoverdl"
SRC_URI="https://github.com/xlenore/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

# shellcheck disable=SC2016
RDEPEND="${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-lang/python[tk(+)]
		dev-python/customtkinter[${PYTHON_USEDEP}]
		dev-python/darkdetect[${PYTHON_USEDEP}]
		dev-python/pillow[${PYTHON_USEDEP}]
		dev-python/pyyaml[${PYTHON_USEDEP}]
		dev-python/requests[${PYTHON_USEDEP}]
		dev-python/termcolor[${PYTHON_USEDEP}]
		dev-python/tqdm[${PYTHON_USEDEP}]
	')"

src_install() {
	# gui.py imports its sibling pscoverdl module and loads resources relative
	# to its own path, so the whole tree is installed together and launched
	# with that directory on sys.path.
	insinto "/usr/share/${PN}"
	doins -r src/app src/icons src/resources
	doins src/gui.py src/pscoverdl.py

	cat > "${T}/${PN}" <<-EOF || die
		#!/usr/bin/env python3
		import os, runpy, sys
		d = "${EPREFIX}/usr/share/${PN}"
		sys.path.insert(0, d)
		runpy.run_path(os.path.join(d, "gui.py"), run_name="__main__")
	EOF
	exeinto /usr/bin
	newexe "${T}/${PN}" "${PN}"
	python_fix_shebang "${ED}/usr/bin/${PN}"

	dodoc README.md
}
