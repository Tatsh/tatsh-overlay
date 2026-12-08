# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )
PYTHON_REQ_USE="tk"

inherit desktop python-single-r1

DESCRIPTION="OBD-II vehicle diagnostic tool for ELM327 serial adapters"
HOMEPAGE="https://o3diag.openw3rk.de/ https://github.com/openw3rk-DEVELOP/o3DIAG"
SRC_URI="https://github.com/openw3rk-DEVELOP/o3DIAG/archive/refs/tags/${PV}-linux.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/o3DIAG-${PV}-linux"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

# shellcheck disable=SC2016
RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep 'dev-python/pyserial[${PYTHON_USEDEP}]')
"

src_install() {
	# The script finds its assets and DTC list next to itself.
	insinto /usr/share/"${PN}"
	doins -r o3diag.py o3assets o3DIAG_Pcodes_list_english.o3script
	python_fix_shebang "${ED}"/usr/share/"${PN}"/o3diag.py
	fperms +x /usr/share/"${PN}"/o3diag.py
	printf '#!/bin/sh\nexec "%s" "$@"\n' "${EPREFIX}/usr/share/${PN}/o3diag.py" > "${T}/${PN}" || die
	dobin "${T}/${PN}"

	newicon o3assets/o3DIAG_logo.png "${PN}.png"
	make_desktop_entry "${PN}" o3DIAG "${PN}" "Utility;"
	einstalldocs
}
