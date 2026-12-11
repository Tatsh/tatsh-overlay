# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Passively discover URLs for a domain from many online sources"
HOMEPAGE="https://github.com/hueristiq/xurlfind3r"
SRC_URI="https://github.com/hueristiq/${PN}/archive/refs/tags/${PV}.tar.gz
	-> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="MIT Apache-2.0 BSD Unlicense"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.25.0:="

src_compile() {
	ego build -o "${PN}" ./cmd/"${PN}"
}

src_install() {
	dobin "${PN}"
	einstalldocs
}
