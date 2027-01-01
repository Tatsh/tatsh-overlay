# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop xdg

MY_PN="MarioPartyTrinityRecompiled"
MY_P="${MY_PN}-v${PV}-linux-x64"

DESCRIPTION="Static recompilation of Mario Party 1, 2 and 3 (N64, USA) as one game"
HOMEPAGE="https://github.com/n64hub/mario-party-trinity-recomp"
SRC_URI="
	https://github.com/n64hub/mario-party-trinity-recomp/releases/download/v${PV}/${MY_P}.tar.gz
	https://raw.githubusercontent.com/n64hub/mario-party-trinity-recomp/v${PV}/icons/512.png
		-> ${P}-512.png
"
S="${WORKDIR}/${MY_P}"

# The binary holds code recompiled from the Nintendo games.
LICENSE="GPL-3 OFL-1.1 all-rights-reserved"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="bindist mirror strip"

RDEPEND="
	app-accessibility/at-spi2-core:2
	dev-libs/glib:2
	media-libs/freetype:2
	media-libs/harfbuzz
	media-libs/libsdl2
	media-libs/vulkan-loader
	sys-devel/gcc
	x11-libs/cairo
	x11-libs/gdk-pixbuf:2
	x11-libs/gtk+:3
	x11-libs/pango
"

QA_PREBUILT="usr/libexec/${PN}/${MY_PN}"

src_unpack() {
	unpack "${MY_P}.tar.gz"
}

src_install() {
	# The system provides these.
	rm libSDL2-2.0.so.0 libatomic.so.1 || die
	insinto "/usr/libexec/${PN}"
	doins -r .
	fperms +x "/usr/libexec/${PN}/${MY_PN}"
	# The program finds its assets beside /proc/self/exe.
	dosym -r "/usr/libexec/${PN}/${MY_PN}" "/usr/bin/${MY_PN}"
	newicon -s 512 "${DISTDIR}/${P}-512.png" "${PN}.png"
	make_desktop_entry "${MY_PN}" "Mario Party Trinity: Recompiled" "${PN}" "Game;BoardGame;"
}

pkg_postinst() {
	xdg_pkg_postinst
	elog "You need your own USA ROMs of Mario Party, Mario Party 2 and Mario Party 3."
	elog "Select them in the launcher at the first start. Settings, saves and ROMs"
	elog "are kept in ~/.config/${MY_PN}. The built-in updater cannot replace a"
	elog "system install; disable it under Game Options, Check for Updates."
}
