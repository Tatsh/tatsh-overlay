# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Open-source replacement PlayStation 2 BIOS for emulators"
HOMEPAGE="https://github.com/TamaribaEmu/OpenPS2BIOS"
SRC_URI="https://github.com/TamaribaEmu/OpenPS2BIOS/releases/download/v${PV}/OpenPS2BIOS-${PV}.bin"
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# The distfile is a raw 4 MiB BIOS image, not an archive.
src_unpack() { :; }

src_install() {
	insinto "/usr/share/${PN}"
	newins "${DISTDIR}/OpenPS2BIOS-${PV}.bin" OpenPS2BIOS.bin
}

pkg_postinst() {
	elog "The open-source PS2 BIOS is installed at:"
	elog "    ${EROOT}/usr/share/${PN}/OpenPS2BIOS.bin"
	elog "Point your PS2 emulator (e.g. games-emulation/pcsx2) at this file."
}
