# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit perl-module

DESCRIPTION="PostgreSQL Database Security Assessment Tool"
HOMEPAGE="https://github.com/HexaCluster/pgdsat"
SRC_URI="https://github.com/HexaCluster/${PN}/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz"
S="${WORKDIR}/${P}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="dev-db/postgresql"
