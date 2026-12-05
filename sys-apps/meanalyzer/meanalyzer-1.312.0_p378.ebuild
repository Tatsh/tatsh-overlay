# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )

inherit python-single-r1

MY_PV="${PV/_p/-r}"

DESCRIPTION="Intel Engine and Graphics firmware analysis tool"
HOMEPAGE="https://github.com/platomav/MEAnalyzer"
SRC_URI="https://github.com/platomav/MEAnalyzer/archive/refs/tags/v${MY_PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/MEAnalyzer-${MY_PV}"

LICENSE="BSD-2-with-patent"
SLOT="0"
KEYWORDS="~amd64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

# shellcheck disable=SC2016
RDEPEND="${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-python/colorama[${PYTHON_USEDEP}]
		dev-python/crccheck[${PYTHON_USEDEP}]
		dev-python/pltable[${PYTHON_USEDEP}]
	')"

src_prepare() {
	default
	# Write reports to the current directory, not next to the installed script.
	sed -e 's/^out_dir = param.out_dir or mea_dir$/out_dir = param.out_dir or os.getcwd()/' \
		-i MEA.py || die
	grep -q 'or os.getcwd()' MEA.py || die "out_dir sed failed"
	# Only set the terminal title on a terminal: colorama, which strips escape
	# codes from a pipe, crashes on this one outside Windows.
	sed -e "s/^elif sys_os.startswith('linux') or sys_os == 'darwin' : sys.stdout.write/elif sys.stdout.isatty() and (sys_os.startswith('linux') or sys_os == 'darwin') : sys.stdout.write/" \
		-i MEA.py || die
	grep -q 'sys.stdout.isatty() and' MEA.py || die "title sed failed"
}

src_install() {
	# MEA.py reads its databases from the directory it really lives in.
	insinto "/usr/share/${PN}"
	doins MEA.dat FileTable.dat Huffman.dat
	exeinto "/usr/share/${PN}"
	doexe MEA.py
	python_fix_shebang "${ED}/usr/share/${PN}/MEA.py"
	dosym -r "/usr/share/${PN}/MEA.py" /usr/bin/meanalyzer
	dodoc Changelog.txt README.md
}
