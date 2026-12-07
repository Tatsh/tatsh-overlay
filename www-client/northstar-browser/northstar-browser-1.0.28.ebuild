# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit meson toolchain-funcs xdg

# subprojects/quickjs.wrap: Northstar patches QuickJS, so it is built bundled.
QUICKJS_COMMIT="1febd3c32a91a246a452428b33020a4a5ebc2c21"
# subprojects/wuffs.wrap (single-header library, not packaged).
WUFFS_PV="0.4.0-alpha.12"

DESCRIPTION="Web browser with its own engine, not based on Firefox or Chromium"
HOMEPAGE="https://github.com/nordstjernen-web/northstar-browser"
SRC_URI="
	https://github.com/nordstjernen-web/northstar-browser/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/bellard/quickjs/archive/${QUICKJS_COMMIT}.tar.gz -> quickjs-${QUICKJS_COMMIT}.gh.tar.gz
	https://github.com/google/wuffs/archive/refs/tags/v${WUFFS_PV}.tar.gz -> wuffs-${WUFFS_PV}.tar.gz
"
S="${WORKDIR}/northstar-web-browser-${PV}"

# QuickJS is MIT, wuffs Apache-2.0.
LICENSE="GPL-3 Apache-2.0 MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+av1 +avif +gstreamer +h264 +vp9"

DEPEND="
	app-arch/brotli
	app-arch/zstd
	app-text/enchant:2
	dev-db/sqlite:3
	dev-libs/glib:2
	dev-libs/lexbor
	dev-libs/openssl:=
	gui-libs/gtk:4
	media-libs/fontconfig
	media-libs/freetype
	media-libs/harfbuzz:=
	media-libs/libepoxy
	media-libs/libsdl3
	media-libs/libvorbis
	media-libs/opus
	media-libs/opusfile
	net-libs/libpsl
	net-misc/curl
	sys-libs/libseccomp
	virtual/zlib:=
	x11-libs/cairo
	av1? ( media-libs/dav1d:= )
	avif? ( media-libs/libavif:= )
	gstreamer? (
		media-libs/gst-plugins-base:1.0
		media-libs/gstreamer:1.0
	)
	h264? ( media-libs/openh264:= )
	vp9? ( media-libs/libvpx:= )
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

# Debug flags only for debug build types, so buildtype=plain leaves CFLAGS
# alone instead of adding -g3 -fno-omit-frame-pointer.
PATCHES=( "${FILESDIR}/${PN}-plain-buildtype.patch" )

src_unpack() {
	unpack "${P}.gh.tar.gz" "quickjs-${QUICKJS_COMMIT}.gh.tar.gz"
}

src_prepare() {
	default

	# Meson unpacks and patches wrap-file sources itself, from the cache.
	mkdir subprojects/packagecache || die
	cp "${DISTDIR}/wuffs-${WUFFS_PV}.tar.gz" subprojects/packagecache/ || die

	# A wrap-git source is only patched when meson downloads it.
	mv "${WORKDIR}/quickjs-${QUICKJS_COMMIT}" subprojects/quickjs || die
	cp -r subprojects/packagefiles/quickjs/. subprojects/quickjs/ || die
	local patch patches
	patches=$(sed -n 's/^diff_files = //p' subprojects/quickjs.wrap) || die
	pushd subprojects/quickjs >/dev/null || die
	for patch in ${patches//,/ }; do
		eapply "../packagefiles/${patch}"
	done
	popd >/dev/null || die
}

src_configure() {
	local emesonargs=(
		"-Db_lto=$(tc-is-lto && echo true || echo false)"
		-Daudio=enabled
		"$(meson_feature av1)"
		"$(meson_feature avif)"
		"$(meson_feature gstreamer)"
		"$(meson_feature h264)"
		-Dmediafoundation=disabled
		# Upstream's PDF.js wrap is an npm package.
		-Dpdfjs=disabled
		"$(meson_feature vp9)"
		# WAMR is not packaged.
		-Dwasm=disabled
		-Dwebgl=disabled
	)
	meson_src_configure
}
