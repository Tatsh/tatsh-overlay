# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )

inherit python-single-r1

SHA="410bd3bf322fbc051fc9e9cf4cdf4ea1390a9c26"

DESCRIPTION="Load, extract, decrypt and replace sections of Xbox 360 NAND dumps"
HOMEPAGE="https://github.com/acabey/flash-dump-tool"
SRC_URI="https://github.com/acabey/${PN}/archive/${SHA}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${SHA}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

# shellcheck disable=SC2016
RDEPEND="${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-python/pycryptodome[${PYTHON_USEDEP}]
	')"

PATCHES=(
	# The keys module upstream keeps private (with the well-known 1BL key),
	# reading CB from its start, a static getAvailableStructures, the undefined
	# args.verbose, and creating ./output/ for extracted sections.
	"${FILESDIR}/${PN}-fixes.patch"
)

src_install() {
	# Its package is called "lib", so it stays next to the scripts.
	insinto "/usr/share/${PN}"
	doins -r lib
	exeinto "/usr/share/${PN}"
	doexe flash-dump.py xersa2pem.py
	python_fix_shebang "${ED}/usr/share/${PN}"
	dosym -r "/usr/share/${PN}/flash-dump.py" /usr/bin/flash-dump
	dosym -r "/usr/share/${PN}/xersa2pem.py" /usr/bin/xersa2pem
	dodoc README.md
}

pkg_postinst() {
	elog "flash-dump reads images without NAND spare (ECC) data. Strip it from raw"
	elog "dumps first (every 0x210-byte page is 0x200 bytes of data and 0x10 of spare)."
}
