# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

COMMIT="5c5f266b71aa55aeec8cb4d823f19e7c4348f3bd"
IMGUI_COMMIT="801645d35092c8da0eeabe71d7c1997c47aa3648"
MICROPROFILE_COMMIT="bca802bae1e252fde133dff54c47ba8d3a950c1d"

DESCRIPTION="Open source reimplementation of Grand Theft Auto III (game data required)"
HOMEPAGE="https://openrw.org/ https://github.com/rwengine/openrw"
SRC_URI="
	https://github.com/rwengine/openrw/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/ocornut/imgui/archive/${IMGUI_COMMIT}.tar.gz
		-> imgui-${IMGUI_COMMIT}.tar.gz
	https://github.com/jonasmr/microprofile/archive/${MICROPROFILE_COMMIT}.tar.gz
		-> microprofile-${MICROPROFILE_COMMIT}.tar.gz
"
S="${WORKDIR}/${PN}-${COMMIT}"

# Dear ImGui and microprofile are MIT and Unlicense.
LICENSE="GPL-3 MIT Unlicense"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-libs/boost:=
	media-libs/freetype:2
	media-libs/glm
	media-libs/libsdl2[opengl]
	media-libs/openal
	media-video/ffmpeg:=
	sci-physics/bullet:=
	virtual/opengl
"
RDEPEND="${DEPEND}"

PATCHES=( "${FILESDIR}/${PN}-boost-system.patch" )

src_prepare() {
	# The submodules (empty in the archive).
	rmdir external/imgui/imgui external/microprofile/microprofile || die
	mv "${WORKDIR}/imgui-${IMGUI_COMMIT}" external/imgui/imgui || die
	mv "${WORKDIR}/microprofile-${MICROPROFILE_COMMIT}" \
		external/microprofile/microprofile || die
	# An unused example that declares CMake < 3.5 (the backends next to it are
	# used).
	rm -r external/imgui/imgui/examples/example_glfw_vulkan || die
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		# rwcore, rwengine and the imgui wrappers are internal libraries.
		-DBUILD_SHARED_LIBS=OFF
		-DBUILD_TESTS=OFF
		-DBUILD_TOOLS=OFF
		-DBUILD_VIEWER=OFF
	)
	cmake_src_configure
}

src_install() {
	dobin "${BUILD_DIR}/rwgame/rwgame"
	dodoc README.md
}

pkg_postinst() {
	elog "OpenRW needs the data of a Grand Theft Auto III PC installation. Point"
	elog "rwgame at it with --gamedata PATH, or create ~/.config/OpenRW/openrw.ini:"
	elog "  [game]"
	elog "  path=/path/to/gta3"
}
