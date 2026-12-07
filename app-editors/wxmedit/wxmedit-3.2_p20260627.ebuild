# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

WX_GTK_VER="3.2-gtk3"

inherit autotools wxwidgets xdg

COMMIT="e20a9be230b4a78153c4584ecdb9132be926e05c"
MY_PN="wxMEdit"

DESCRIPTION="Cross-platform text and hex editor (fork of MadEdit)"
HOMEPAGE="https://wxmedit.github.io/ https://github.com/wxMEdit/wxMEdit"
SRC_URI="https://github.com/wxMEdit/wxMEdit/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_PN}-${COMMIT}"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-libs/glib:2
	dev-libs/icu:=
	net-misc/curl
	x11-libs/gtk+:3
	x11-libs/wxGTK:${WX_GTK_VER}[X]
"
RDEPEND="${DEPEND}"
BDEPEND="
	dev-libs/boost
	sys-devel/gettext
	virtual/pkgconfig
"

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	setup-wxwidgets
	econf --with-wx-config="${WX_CONFIG}"
}
