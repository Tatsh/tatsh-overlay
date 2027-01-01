# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop unpacker xdg

MY_PN="${PN%-bin}"

DESCRIPTION="Screen recorder and demo editor"
HOMEPAGE="https://getopenscreen.com/ https://github.com/getopenscreen/openscreen"
SRC_URI="https://github.com/getopenscreen/openscreen/releases/download/v${PV}/Openscreen-Linux-${PV}.deb"
S="${WORKDIR}"

LICENSE="MIT BSD LGPL-2.1+ MPL-2.0"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="bindist mirror strip"

RDEPEND="
	app-accessibility/at-spi2-core:2
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/mesa[gbm(+)]
	media-video/pipewire
	net-print/cups
	sys-apps/dbus
	sys-apps/xdg-desktop-portal
	sys-libs/glibc
	virtual/udev
	x11-libs/cairo
	x11-libs/gtk+:3
	x11-libs/libX11
	x11-libs/libXcomposite
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXrandr
	x11-libs/libxcb
	x11-libs/libxkbcommon
	x11-libs/pango
	x11-misc/xdg-utils
"

QA_PREBUILT="usr/lib*/${MY_PN}/*"

src_install() {
	local dest
	dest="/usr/$(get_libdir)/${MY_PN}"
	# Its updater would replace files owned by the package manager.
	rm opt/Openscreen/resources/app-update.yml || die
	insinto "${dest}"
	doins -r opt/Openscreen/.
	local f
	while IFS= read -r -d '' f; do
		fperms +x "${dest}/${f#opt/Openscreen/}"
	done < <(find opt/Openscreen -type f -perm -u+x -print0)
	fperms 4711 "${dest}/chrome-sandbox"
	dosym -r "${dest}/${MY_PN}" "/usr/bin/${MY_PN}"

	insinto /usr/share
	doins -r usr/share/icons
	sed -e "s|^Exec=/opt/Openscreen/openscreen|Exec=${MY_PN}|" \
		usr/share/applications/openscreen.desktop > "${T}/${MY_PN}.desktop" || die
	newmenu "${T}/${MY_PN}.desktop" "${MY_PN}.desktop"
}
