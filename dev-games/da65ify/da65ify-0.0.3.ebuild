# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="Generate da65 project files from an NES file and an FCEUX CDL file"
HOMEPAGE="https://github.com/threecreepio/da65ify"
SRC_URI="https://github.com/threecreepio/da65ify/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${P}"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"

src_compile() {
	emake CC="$(tc-getCC)" HOST=
}

src_install() {
	dobin da65ify
	einstalldocs
}
