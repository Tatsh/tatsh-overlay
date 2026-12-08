# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic

DESCRIPTION="User-space PlayStation 5 compatibility layer"
HOMEPAGE="https://github.com/mattias800/prosper"
SRC_URI="https://github.com/mattias800/prosper/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${P}/prosper"

# No licence; bundled Dear ImGui and libatrac9 are MIT, stb is public domain.
LICENSE="all-rights-reserved MIT public-domain"
SLOT="0"
KEYWORDS="~amd64"
# Only prosper-app is built, not the ~200 test programs.
RESTRICT="bindist mirror test"

DEPEND="
	media-libs/libsdl3
	media-libs/libva:=
	media-libs/vulkan-loader
	media-video/ffmpeg:=
	virtual/zlib:=
"
RDEPEND="${DEPEND}"
BDEPEND="
	dev-util/spirv-tools
	dev-util/vulkan-headers
	virtual/pkgconfig
"

src_configure() {
	# The *_c handlers are only referenced from top-level asm trampolines, so
	# LTO discards them ("undefined reference to fiber_run_c" and others).
	filter-lto
	local mycmakeargs=(
		-DPROSPER_APP=ON
		-DPROSPER_PAD_SDL3=ON
	)
	cmake_src_configure
}

src_compile() {
	# Only the frontend; the project also defines about 200 test programs.
	cmake_src_compile prosper-app
}

src_install() {
	dobin "${BUILD_DIR}/prosper-app"
	dodoc ../README.md
}
