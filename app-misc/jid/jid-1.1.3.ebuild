# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="JSON incremental digger: drill down JSON interactively with filters"
HOMEPAGE="https://github.com/simeji/jid"
SRC_URI="https://github.com/simeji/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="MIT"
# Vendored modules
LICENSE+=" Apache-2.0 BSD BSD-2 ISC MIT"
SLOT="0"
KEYWORDS="~amd64"

src_compile() {
	ego build -o "${PN}" ./cmd/"${PN}"
}

src_test() {
	ego test ./...
}

src_install() {
	dobin "${PN}"
	dodoc ChangeLog README.md
}
