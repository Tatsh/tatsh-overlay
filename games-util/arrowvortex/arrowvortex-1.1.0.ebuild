# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake desktop xdg

MY_PN="ArrowVortex"

DESCRIPTION="StepMania and osu!mania simfile (chart) editor"
HOMEPAGE="https://github.com/uvcat7/ArrowVortex"
SRC_URI="https://github.com/uvcat7/ArrowVortex/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_PN}-${PV}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/aubio
	media-libs/freetype:2
	media-libs/iir1
	media-libs/libmad
	media-libs/libogg
	media-libs/libsdl3[opengl]
	media-libs/libvorbis
	media-video/ffmpeg:=
	virtual/opengl
"
RDEPEND="${DEPEND}"
BDEPEND="
	dev-libs/stb
	virtual/pkgconfig
"

PATCHES=( "${FILESDIR}/${PN}-without-vcpkg.patch" )

src_configure() {
	local mycmakeargs=(
		# Upstream runs clang-tidy on every build when it is installed.
		-DCLANG_TIDY_EXE=OFF
	)
	cmake_src_configure
}

src_install() {
	# The editor changes into its own directory and loads assets/,
	# noteskins/ and settings/ from there. User settings go to
	# ${XDG_CONFIG_HOME}/arrowvortex.
	local dir
	dir="/usr/$(get_libdir)/${PN}"
	exeinto "${dir}"
	doexe "${BUILD_DIR}/bin/${MY_PN}"
	insinto "${dir}"
	doins -r bin/{assets,noteskins,settings}
	dosym -r "${dir}/${MY_PN}" /usr/bin/arrowvortex

	domenu arrowvortex.desktop
	newicon -s 256 "bin/assets/arrow vortex icon.png" arrowvortex.png
	dodoc CREDITS README.md
}
