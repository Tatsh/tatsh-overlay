# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Command-line tool for the Riot text and vector search engine indexes"
HOMEPAGE="https://github.com/vcaesar/riot"
SRC_URI="https://github.com/vcaesar/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="Apache-2.0"
# vendored modules
LICENSE+=" BSD BSD-2 MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.26.0"

src_compile() {
	ego build -o "${PN}" ./cmd/"${PN}"
}

src_test() {
	ego test ./...
}

src_install() {
	dobin "${PN}"
	einstalldocs
}
