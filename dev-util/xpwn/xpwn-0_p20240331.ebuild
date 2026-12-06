# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic

MY_COMMIT="20c32e5c12d1b22a9d55a59a0ff6267f539b77f4"

DESCRIPTION="Tools for manipulating iOS firmware, DMG and IPSW files"
HOMEPAGE="https://github.com/planetbeing/xpwn"
SRC_URI="https://github.com/planetbeing/xpwn/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${MY_COMMIT}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

# FindUSB.cmake looks for the libusb-0.1 API (usb.h), provided by libusb-compat.
DEPEND="
	dev-libs/libusb-compat
	dev-libs/openssl:=
	media-libs/libpng:=
	virtual/zlib
"
RDEPEND="${DEPEND}"

DOCS=( README.markdown )

src_prepare() {
	cmake_src_prepare
	# ipsw loads its firmware patch bundles from a cwd-relative "FirmwareBundles/"
	# directory; point it at the installed datadir instead.
	sed -i -e "s|\"FirmwareBundles/\"|\"${EPREFIX}/usr/share/${PN}/FirmwareBundles/\"|" \
		ipsw-patch/main.c || die
}

src_configure() {
	# The bundled minizip is pre-C99 and trips GCC 14+ permerrors
	# (-Wincompatible-pointer-types against modern zlib's z_crc_t); -fpermissive
	# downgrades these back to warnings. dfu-util declares a non-extern global
	# `debug` in a shared header, which GCC 10+ (-fno-common default) rejects as
	# a multiple definition; -fcommon restores tentative-definition merging.
	append-flags -fpermissive -fcommon
	# The internal helper libs (xpwn, dmg, hfs, common, minizip) have no install
	# rule; build them static so they link into the tools instead of leaving
	# unresolved NEEDED entries at runtime.
	local mycmakeargs=( -DBUILD_SHARED_LIBS=OFF )
	cmake_src_configure
}

src_install() {
	# Upstream's CMake installs every target and data dir to the prefix root
	# (DESTINATION .); place binaries and data in FHS locations instead.
	local b
	for b in dfu-util/dfu-util dmg/dmg dripwn/dripwn hdutil/hdutil hfs/hfsplus \
		ipsw-patch/imagetool ipsw-patch/ipsw ipsw-patch/xpwntool xpwn/xpwn; do
		dobin "${BUILD_DIR}/${b}"
	done
	insinto "/usr/share/${PN}"
	doins -r ipsw-patch/FirmwareBundles
	einstalldocs
}
