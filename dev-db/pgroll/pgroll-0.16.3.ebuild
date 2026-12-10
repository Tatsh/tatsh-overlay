# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit flag-o-matic go-env go-module

DESCRIPTION="Zero-downtime, reversible schema migrations for PostgreSQL"
HOMEPAGE="https://pgroll.com/ https://github.com/xataio/pgroll"
SRC_URI="https://github.com/xataio/${PN}/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
# Tests start PostgreSQL containers with testcontainers.
RESTRICT="test"

BDEPEND=">=dev-lang/go-1.26.3"

src_configure() {
	# The vendored PostgreSQL parser has mismatched declarations across units.
	filter-lto
	go-env_set_compile_environment
}

src_compile() {
	ego build -tags netgo,osusergo -ldflags "-X github.com/xataio/pgroll/cmd.Version=${PV}" -o "${PN}" .
}

src_install() {
	dobin "${PN}"
	einstalldocs
	dodoc -r docs
}
