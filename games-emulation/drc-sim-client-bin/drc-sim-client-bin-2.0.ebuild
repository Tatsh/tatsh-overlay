# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop java-pkg-2

MY_PN="${PN%-bin}"

DESCRIPTION="Desktop client for the DRC Sim Wii U gamepad simulator"
HOMEPAGE="https://github.com/opencma/drc-sim-client"
SRC_URI="https://github.com/opencma/${MY_PN}/releases/download/v${PV}/${MY_PN}-${PV}.jar"
S="${WORKDIR}"

LICENSE="GPL-2+"
SLOT="0"
KEYWORDS="~amd64"

# The bundled LWJGL 2 natives need libjawt's SUNWprivate_1.1 symbols, which
# Java 10 and later dropped.
RDEPEND="
	games-emulation/drc-sim
	virtual/jre:1.8
"

QA_PREBUILT="*"

src_unpack() {
	:
}

src_install() {
	java-pkg_newjar "${DISTDIR}/${MY_PN}-${PV}.jar" "${MY_PN}.jar"
	java-pkg_dolauncher "${MY_PN}" --jar "${MY_PN}.jar"
	make_desktop_entry "${MY_PN}" "DRC Sim Client" "" "Game;Emulator;"
}

pkg_postinst() {
	elog "Pair and run the server from games-emulation/drc-sim, then connect"
	elog "${MY_PN} to it."
}
