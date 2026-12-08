# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Utility for checking if a web server supports HTTP/2"
HOMEPAGE="https://github.com/xyproto/http2check"
SRC_URI="https://github.com/xyproto/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="BSD"
# vendored modules
LICENSE+=" BSD-2"
SLOT="0"
KEYWORDS="~amd64"

src_compile() {
	ego build -o "${PN}" .
}

src_install() {
	dobin "${PN}"
	einstalldocs
}
