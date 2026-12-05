# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

MY_PV="${PV/_p/-procursus}"

DESCRIPTION="Link Identity Editor: sign Mach-O binaries and edit their entitlements"
HOMEPAGE="https://github.com/ProcursusTeam/ldid"
SRC_URI="https://github.com/ProcursusTeam/${PN}/archive/refs/tags/v${MY_PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${MY_PV}"

LICENSE="AGPL-3"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="app-pda/libplist:=
	dev-libs/openssl:="
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_compile() {
	emake CC="$(tc-getCC)" CXX="$(tc-getCXX)" VERSION="${MY_PV}"
}

src_install() {
	emake DESTDIR="${D}" PREFIX="${EPREFIX}/usr" install
	dodoc README.md
}
