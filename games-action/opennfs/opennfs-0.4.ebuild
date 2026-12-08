# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Open source Need for Speed 1-5 engine reimplementation (game data required)"
HOMEPAGE="https://github.com/OpenNFS/OpenNFS"
# Tag v0.4 (commit 7b4bc80ce93b7fe2c3f5af069a728a6eac27b3c0) with its submodules, minus
# the copies of Bullet, GLEW, GLFW, FreeType and googletest.
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-full.tar.xz"

# Bundled g3log (Unlicense), miniaudio, Dear ImGui, ImPlot, nlohmann json and
# tinyobjloader (MIT).
LICENSE="MIT Unlicense"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-libs/stb
	media-libs/freetype:2
	media-libs/glew:0=
	media-libs/glfw
	sci-physics/bullet:=
	virtual/opengl
"
RDEPEND="${DEPEND}"

PATCHES=( "${FILESDIR}/${PN}-system-libs.patch" )

src_prepare() {
	# Unused examples that declare CMake < 3.5.
	rm -r include/imgui/examples || die
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DONFS_SYSTEM_LIBS=ON
		-DONFS_BUILD_TESTS=OFF
		-DONFS_BUILD_TOOLS=OFF
		# LibOpenNFS, the audio and physics helpers are internal.
		-DBUILD_SHARED_LIBS=OFF
	)
	cmake_src_configure
}

src_install() {
	local dir
	dir="/usr/$(get_libdir)/${PN}"
	exeinto "${dir}"
	doexe "${BUILD_DIR}/OpenNFS"
	insinto "/usr/share/${PN}"
	doins -r resources shaders
	sed -e "s|@LIBDIR@|${EPREFIX}${dir}|" "${FILESDIR}/${PN}.sh" > "${T}/${PN}" || die
	dobin "${T}/${PN}"
	dodoc README.md
}

pkg_postinst() {
	elog "Copy each Need for Speed game into ~/.local/share/opennfs/resources/ as"
	elog "NFS_2_SE, NFS_3, NFS_4, ... (see the OpenNFS README), then run opennfs."
}
