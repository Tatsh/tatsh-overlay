# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Query multiple databases and files with SQL joins"
HOMEPAGE="https://github.com/cube2222/octosql"
SRC_URI="https://github.com/cube2222/octosql/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="MPL-2.0"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.18"

src_compile() {
	# A source subdirectory is also named octosql, so -o must point outside the
	# tree or `go build` writes the binary into that directory.
	ego build -o "${T}/${PN}" .
}

src_install() {
	dobin "${T}/${PN}"
	einstalldocs
}
