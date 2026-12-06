# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Documentation generator plugin for protocol buffers"
HOMEPAGE="https://github.com/pseudomuto/protoc-gen-doc"
SRC_URI="https://github.com/pseudomuto/protoc-gen-doc/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.17"

src_compile() {
	ego build -o "${PN}" ./cmd/protoc-gen-doc
}

src_install() {
	dobin "${PN}"
	einstalldocs
}
