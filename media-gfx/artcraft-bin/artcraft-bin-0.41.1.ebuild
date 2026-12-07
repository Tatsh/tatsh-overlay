# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit xdg

MY_PN="${PN%-bin}"
MY_P="${MY_PN}-${PV}-linux-x86_64"

DESCRIPTION="Intentional crafting engine for artists, designers and filmmakers (binary)"
HOMEPAGE="https://getartcraft.com/ https://github.com/storytold/artcraft"
# A Tauri application with a Node frontend and a 1.4 GB repository; upstream's
# signed release build.
SRC_URI="https://github.com/storytold/artcraft/releases/download/${MY_PN}-v${PV}/${MY_P}.tar.gz"
S="${WORKDIR}/${MY_P}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist mirror strip"

RDEPEND="
	dev-libs/glib:2
	net-libs/libsoup:3.0
	net-libs/webkit-gtk:4.1
	sys-apps/dbus
	x11-libs/cairo
	x11-libs/gdk-pixbuf:2
	x11-libs/gtk+:3
"

QA_PREBUILT="usr/bin/${MY_PN}"

src_install() {
	dobin "bin/${MY_PN}"
	insinto /usr/share
	doins -r share/{applications,icons,metainfo}
}
