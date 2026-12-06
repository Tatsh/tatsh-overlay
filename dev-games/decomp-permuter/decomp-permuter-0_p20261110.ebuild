# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..14} )

inherit python-single-r1

COMMIT="860b6d95b5350c2677c89b0c195c7bf3bb6bad0b"

DESCRIPTION="Randomly permutes C source to match a target binary, for decompilation"
HOMEPAGE="https://github.com/simonlindholm/decomp-permuter"
SRC_URI="https://github.com/simonlindholm/decomp-permuter/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

# pycparser is bundled (perm_pycparser). tomllib is in the standard library;
# tomli-w and pynacl are only needed by the permuter@home networking commands.
# shellcheck disable=SC2016
RDEPEND="${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-python/levenshtein[${PYTHON_USEDEP}]
		dev-python/pynacl[${PYTHON_USEDEP}]
		dev-python/tomli-w[${PYTHON_USEDEP}]
	')"

PATCHES=( "${FILESDIR}/${PN}-tomllib.patch" )

src_install() {
	# No build system (pyproject has no build-backend); the scripts import their
	# sibling src/ package and read default_weights.toml relative to it, so ship
	# the whole tree together and launch each entry point from that directory.
	insinto "/usr/share/${PN}"
	doins -r src perm_pycparser default_weights.toml prelude.inc
	doins permuter.py import.py pah.py strip_other_fns.py

	local entry
	for entry in \
		"${PN}:permuter.py" \
		"${PN}-import:import.py" \
		"${PN}-pah:pah.py" \
	; do
		cat > "${T}/${entry%%:*}" <<-EOF || die
			#!/bin/sh
			exec "${EPREFIX}/usr/bin/${EPYTHON}" \\
				"${EPREFIX}/usr/share/${PN}/${entry##*:}" "\$@"
		EOF
		exeinto /usr/bin
		newexe "${T}/${entry%%:*}" "${entry%%:*}"
	done

	python_fix_shebang "${ED}/usr/share/${PN}"
	dodoc README.md USAGE.md
}
