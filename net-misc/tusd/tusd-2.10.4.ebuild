# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Resumable file upload server implementing the tus protocol"
HOMEPAGE="https://github.com/tus/tusd"
SRC_URI="https://github.com/tus/tusd/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.26.11"

src_compile() {
	ego build -o "${PN}" ./cmd/tusd
}

src_install() {
	dobin "${PN}"
	einstalldocs
}
