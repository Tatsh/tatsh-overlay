# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit qmake-utils

DESCRIPTION="Qt6 hex editor with scripting for reverse engineering"
HOMEPAGE="https://github.com/road-t/RTHextion"
SRC_URI="https://github.com/road-t/RTHextion/archive/refs/tags/v3.0.5-alpha.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/RTHextion-3.0.5-alpha"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="dev-qt/qtbase:6[concurrent,gui,network,widgets]"
RDEPEND="${DEPEND}"

src_configure() {
	cd src || die
	eqmake6 rthextion.pro
}

src_compile() {
	emake -C src
}

src_install() {
	dobin src/RTHextion
	einstalldocs
}
