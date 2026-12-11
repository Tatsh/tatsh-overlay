# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

MY_SHA="69772c72f3c08f021ec9fa4c386f2b3df60a38b7"

DESCRIPTION="Tool for Apple IMG4 firmware containers"
HOMEPAGE="https://github.com/xerub/img4lib"
SRC_URI="https://github.com/xerub/img4lib/archive/${MY_SHA}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${MY_SHA}"

LICENSE="all-rights-reserved APSL-2"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="dev-libs/lzfse
	dev-libs/openssl:="
RDEPEND="${DEPEND}"

PATCHES=( "${FILESDIR}/${PN}-openssl-1.1.patch" )

src_prepare() {
	default
	sed -e 's/^CFLAGS = /CFLAGS += /' -e 's/ -O2 -I\. -g / -I. /' -e 's/^LDFLAGS = -g$/LDFLAGS +=/' \
		-i Makefile || die
}

src_compile() {
	emake AR="$(tc-getAR)" CC="$(tc-getCC)" LD="$(tc-getCC)"
}

src_install() {
	dobin img4
	einstalldocs
}
