# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Compiler for Elm, a functional language for reliable web apps"
HOMEPAGE="https://elm-lang.org/ https://github.com/elm/compiler"
SRC_URI="https://github.com/elm/compiler/releases/download/${PV}/elm-${PV}-linux-x64.gz -> ${P}-linux-x64.gz"
S="${WORKDIR}"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

QA_PREBUILT="usr/bin/elm"

src_install() {
	newbin "${P}-linux-x64" elm
}
