# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit udev

DESCRIPTION="Library and tool to talk to Apple's iBoot/iBSS (Recovery and DFU modes) over USB"
HOMEPAGE="https://libimobiledevice.org/ https://github.com/libimobiledevice/libirecovery"
SRC_URI="https://github.com/libimobiledevice/${PN}/releases/download/${PV}/${P}.tar.bz2"

LICENSE="LGPL-2.1+"
SLOT="0/5"
KEYWORDS="~amd64"
IUSE="readline udev"

DEPEND=">=app-pda/libimobiledevice-glue-1.2.0:=
	>=dev-libs/libusb-1.0.3:1
	readline? ( sys-libs/readline:= )"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_configure() {
	# Readline support is enabled when its header is found.
	use readline || export ac_cv_header_readline_readline_h=no
	local myeconfargs=(
		--disable-static
		"$(use_with udev)"
	)
	use udev && myeconfargs+=( --with-udevrulesdir="$(get_udevdir)/rules.d" )
	econf "${myeconfargs[@]}"
}

src_install() {
	default
	find "${ED}" -name '*.la' -delete || die
}

pkg_postinst() {
	use udev && udev_reload
}

pkg_postrm() {
	use udev && udev_reload
}
