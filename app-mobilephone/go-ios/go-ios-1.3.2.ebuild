# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Operating-system-independent implementation of iOS device features"
HOMEPAGE="https://github.com/danielpaulus/go-ios"
SRC_URI="https://github.com/danielpaulus/go-ios/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.26.0"

src_prepare() {
	default
	# The repo ships a go.work workspace (., ./ncm, ./restapi); disable it so
	# the vendored main module builds without workspace mode.
	rm -f go.work go.work.sum || die
}

# The source ships a ./configure script (unrelated shell helper); skip the
# default econf, this is a plain Go build.
src_configure() { :; }

src_compile() {
	ego build -o "${PN}" .
}

src_install() {
	dobin "${PN}"
	einstalldocs
}
