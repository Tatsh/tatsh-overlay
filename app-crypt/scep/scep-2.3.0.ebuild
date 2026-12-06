# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Simple Certificate Enrollment Protocol client and server"
HOMEPAGE="https://github.com/micromdm/scep"
SRC_URI="https://github.com/micromdm/scep/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.16"

src_compile() {
	ego build -o "${PN}" ./cmd/scepclient
}

src_install() {
	dobin "${PN}"
	einstalldocs
}
