# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Sign and notarize macOS applications from any platform"
HOMEPAGE="https://github.com/anchore/quill"
SRC_URI="https://github.com/anchore/quill/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.24.9"

src_compile() {
	# A source subdirectory is also named quill, so -o must point outside the
	# tree or `go build` writes the binary into that directory.
	ego build -o "${T}/${PN}" ./cmd/quill
}

src_install() {
	dobin "${T}/${PN}"
	einstalldocs
}
