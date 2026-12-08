# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop xdg

DESCRIPTION="Converts songs between Rock Band, Guitar Hero, Clone Hero and other rhythm games"
HOMEPAGE="https://github.com/mtolly/onyx"
SRC_URI="https://github.com/mtolly/onyx/releases/download/${PV}/onyx-${PV}-linux-x64.AppImage"
S="${WORKDIR}/squashfs-root"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="strip"

RDEPEND="
	dev-libs/glib:2
	dev-libs/gmp:0
	media-libs/fontconfig
	media-libs/freetype
	media-libs/harfbuzz
	media-libs/libglvnd[X]
	virtual/zlib
	x11-libs/cairo[X]
	x11-libs/libX11
	x11-libs/libXft
	x11-libs/pango[X]
"
BDEPEND="sys-fs/squashfs-tools"

QA_PREBUILT="usr/lib64/onyx/*"

src_unpack() {
	# The squashfs image starts after the runtime's ELF section headers.
	local f="${DISTDIR}/${A}" shoff shentsize shnum
	shoff=$(od -An -tu8 -j40 -N8 "${f}") || die
	shentsize=$(od -An -tu2 -j58 -N2 "${f}") || die
	shnum=$(od -An -tu2 -j60 -N2 "${f}") || die
	unsquashfs -q -n -o $(( shoff + shentsize * shnum )) -d "${S}" "${f}" || die
}

src_install() {
	# The binary finds its bundled libraries through $ORIGIN/../lib and its
	# data next to itself.
	insinto /usr/lib64/onyx
	doins -r usr/lib usr/bin
	fperms +x /usr/lib64/onyx/bin/onyx
	dosym ../lib64/onyx/bin/onyx /usr/bin/onyx
	doicon onyx.png
	domenu onyx.desktop
}
