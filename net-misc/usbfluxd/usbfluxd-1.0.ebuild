# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools

DESCRIPTION="Daemon to share and remotely access usbmuxd devices over a network"
HOMEPAGE="https://github.com/corellium/usbfluxd"
SRC_URI="https://github.com/corellium/usbfluxd/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="|| ( GPL-2 GPL-3 )"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	app-pda/libplist:=
	net-dns/avahi
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_prepare() {
	default
	# libplist >=2.3 now defines its own plist_format_t / PLIST_FORMAT_* enum,
	# colliding with usbfluxd's local copy in utils.{c,h}. Rename the local one
	# (only used by usbfluxd's own plist_write_to_filename helper).
	sed -i \
		-e 's/enum plist_format_t/enum usbfluxd_plist_format/g' \
		-e 's/PLIST_FORMAT_XML/USBFLUXD_PLIST_XML/g' \
		-e 's/PLIST_FORMAT_BINARY/USBFLUXD_PLIST_BINARY/g' \
		usbfluxd/utils.h usbfluxd/utils.c || die
	eautoreconf
}

src_configure() {
	# configure defaults to linking a static libplist (.a), which is not
	# installed; force the shared system libplist instead.
	econf --without-static-libplist
}
