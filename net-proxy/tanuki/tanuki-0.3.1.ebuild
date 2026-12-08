# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Proxy that keeps real target data out of LLM API logs during security testing"
HOMEPAGE="https://github.com/Pigyon/tanuki"
SRC_URI="https://github.com/Pigyon/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="Apache-2.0"
# vendored modules
LICENSE+=" BSD"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.26.0"

src_compile() {
	ego build -o "${T}/${PN}" ./cmd/"${PN}"
}

src_test() {
	ego test ./...
}

src_install() {
	dobin "${T}/${PN}"
	einstalldocs
}
