# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

COMMIT="ef81b7f3ef4bb8db6d429b6dddd7a476e6b0ce02"
MY_PN="OunceCake"

DESCRIPTION="Dump unencrypted romFS and exeFS for Switch 2 games"
HOMEPAGE="https://github.com/misshexa66/OunceCake"
SRC_URI="https://github.com/misshexa66/${MY_PN}/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_PN}-${COMMIT}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=">=net-libs/nodejs-22"

src_install() {
	insinto /usr/share/ouncecake
	doins -r ouncecake.cjs engine
	dodoc README.md

	cat > "${T}/ouncecake" <<-EOF || die
		#!/bin/sh
		exec node /usr/share/ouncecake/ouncecake.cjs "\$@"
	EOF
	dobin "${T}/ouncecake"
}
