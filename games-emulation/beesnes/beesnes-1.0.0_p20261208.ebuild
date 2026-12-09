# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake desktop optfeature

SHA="26448365d3beacfa46d496b762f196b99dadef6f"

DESCRIPTION="Sub-cycle-accurate Nintendo Entertainment System emulator"
HOMEPAGE="https://github.com/L-Spiro/BeesNES"
SRC_URI="https://github.com/L-Spiro/BeesNES/archive/${SHA}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/BeesNES-${SHA}"

LICENSE="LGPL-2.1+ MIT MIT-0 NTSC-CRT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="vulkan"

DEPEND="
	dev-libs/miniz:=
	media-libs/openal
	x11-libs/libX11
	vulkan? ( dev-util/vulkan-headers )
"
# The Vulkan loader is opened at run time and the filter shaders are compiled with glslc.
RDEPEND="
	dev-libs/miniz:=
	media-libs/openal
	x11-libs/libX11
	vulkan? (
		media-libs/shaderc
		media-libs/vulkan-loader
	)
"

PATCHES=(
	"${FILESDIR}/${PN}-install-rules.patch"
	"${FILESDIR}/${PN}-missing-includes.patch"
	"${FILESDIR}/${PN}-simd-none.patch"
	"${FILESDIR}/${PN}-system-miniz.patch"
)

src_prepare() {
	rm -r Src/MiniZ || die
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		"-DBEESNES_RESOURCE_DIR=${EPREFIX}/usr/share/${PN}"
		"-DBEESNES_VULKAN=$(usex vulkan)"
		-DBEESNES_SYSTEM_MINIZ=ON
		-DBEESNES_X86_SIMD=NONE
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	make_desktop_entry BeesNES BeesNES "" "Game;Emulator;"
	dodoc README.md
}

pkg_postinst() {
	optfeature "video recording" media-video/ffmpeg
}
