# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Web-based PostgreSQL database browser"
HOMEPAGE="https://github.com/sosedoff/pgweb"
SRC_URI="https://github.com/sosedoff/pgweb/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.24.0"

src_compile() {
	ego build -o "${PN}" .
}

src_install() {
	dobin "${PN}"
	einstalldocs
}
