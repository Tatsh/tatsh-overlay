# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake desktop meson xdg

# F.E.I.S. needs the SFML 2 API, while ::gentoo's SFML 3 occupies the same slot, so SFML 2 is
# built privately into /usr/lib64/feis. nowide and PlatformFolders are pinned in subprojects/*.wrap.
SFML_PV="2.6.2"
NOWIDE_SHA="960c2016a259275fa9dda68f34624bde87d887bd"
PLATFORMFOLDERS_PV="4.2.0"

DESCRIPTION="Jubeat chart editor"
HOMEPAGE="https://gitlab.com/square-game-liberation-front/F.E.I.S"
SRC_URI="https://gitlab.com/square-game-liberation-front/F.E.I.S/-/archive/v${PV}/F.E.I.S-v${PV}.tar.bz2
	-> ${P}.tar.bz2
	https://github.com/SFML/SFML/archive/${SFML_PV}.tar.gz -> SFML-${SFML_PV}.tar.gz
	https://github.com/boostorg/nowide/archive/${NOWIDE_SHA}.tar.gz -> nowide-${NOWIDE_SHA}.tar.gz
	https://github.com/sago007/PlatformFolders/archive/refs/tags/${PLATFORMFOLDERS_PV}.tar.gz
	-> PlatformFolders-${PLATFORMFOLDERS_PV}.tar.gz"
S="${WORKDIR}/F.E.I.S-v${PV}"

# MIT: F.E.I.S., PlatformFolders, vendored imgui/fmt/json/hsluv/whereami. Boost-1.0: nowide.
# ZLIB: SFML, tinyfiledialogs. CC0-1.0: minimp3. OFL-1.1: Noto fonts.
LICENSE="MIT Boost-1.0 CC0-1.0 OFL-1.1 ZLIB"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="dev-cpp/tomlplusplus:=
	dev-libs/gmp:=
	dev-libs/mpdecimal[cxx]
	media-libs/aubio
	media-libs/flac:=
	media-libs/freetype:2
	media-libs/libogg
	media-libs/libvorbis
	media-libs/openal
	virtual/libudev:=
	virtual/opengl
	x11-libs/libX11
	x11-libs/libXcursor
	x11-libs/libXrandr"
DEPEND="${RDEPEND}
	dev-cpp/eigen:3
	sci-libs/fftw:3.0
	x11-base/xorg-proto"
BDEPEND="dev-util/patchelf
	virtual/pkgconfig"

PATCHES=(
	"${FILESDIR}/${PN}-system-mpdecimal.patch"
	"${FILESDIR}/${PN}-tomlplusplus-3.4.patch"
)

src_prepare() {
	default

	pushd "${WORKDIR}/SFML-${SFML_PV}" >/dev/null || die
	eapply "${FILESDIR}/${PN}-sfml-no-werror.patch"
	popd >/dev/null || die
	CMAKE_USE_DIR="${WORKDIR}/SFML-${SFML_PV}" BUILD_DIR="${WORKDIR}/SFML_build" cmake_prepare

	# meson only applies patch_directory overlays to wraps it downloads itself.
	local sub
	mv "${WORKDIR}/nowide-${NOWIDE_SHA}" subprojects/nowide || die
	mv "${WORKDIR}/PlatformFolders-${PLATFORMFOLDERS_PV}" subprojects/platform_folders || die
	for sub in nowide platform_folders; do
		cp -R "subprojects/packagefiles/${sub}/." "subprojects/${sub}/" || die
	done
}

src_configure() {
	local sfml_prefix="${WORKDIR}/sfml"
	# shellcheck disable=SC2016
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=ON
		-DCMAKE_INSTALL_DOCDIR="${sfml_prefix}/share/doc"
		-DCMAKE_INSTALL_PREFIX="${sfml_prefix}"
		-DCMAKE_INSTALL_RPATH='$ORIGIN'
		-DSFML_BUILD_DOC=OFF
		-DSFML_BUILD_EXAMPLES=OFF
		-DSFML_INSTALL_PKGCONFIG_FILES=ON
		-DSFML_USE_SYSTEM_DEPS=ON
	)
	CMAKE_USE_DIR="${WORKDIR}/SFML-${SFML_PV}" BUILD_DIR="${WORKDIR}/SFML_build" cmake_src_configure
	CMAKE_USE_DIR="${WORKDIR}/SFML-${SFML_PV}" BUILD_DIR="${WORKDIR}/SFML_build" cmake_src_compile
	CMAKE_USE_DIR="${WORKDIR}/SFML-${SFML_PV}" BUILD_DIR="${WORKDIR}/SFML_build" cmake_build install

	local -x PKG_CONFIG_PATH="${PKG_CONFIG_PATH}"
	PKG_CONFIG_PATH="${sfml_prefix}/$(get_libdir)/pkgconfig${PKG_CONFIG_PATH:+:${PKG_CONFIG_PATH}}"
	local emesonargs=(
		--wrap-mode=nodownload
		-Dtests=false
	)
	BUILD_DIR="${WORKDIR}/${P}-build" meson_src_configure
}

src_compile() {
	BUILD_DIR="${WORKDIR}/${P}-build" meson_src_compile
}

src_test() {
	BUILD_DIR="${WORKDIR}/${P}-build" meson_src_test
}

src_install() {
	local private
	private="/usr/$(get_libdir)/${PN}"
	insinto "${private}"
	doins -r "${WORKDIR}/sfml/$(get_libdir)"/libsfml-*.so*
	fperms 0755 "${private}"/libsfml-{audio,graphics,network,system,window}.so."${SFML_PV}"

	newbin "${WORKDIR}/${P}-build/FEIS" f.e.i.s
	patchelf --set-rpath "${EPREFIX}${private}" "${ED}/usr/bin/f.e.i.s" || die

	insinto /usr/share/f.e.i.s
	doins -r assets/.
	newicon -s scalable "images/feis icon.svg" f.e.i.s.svg
	domenu packaging/common/f.e.i.s.desktop
	insinto /usr/share/metainfo
	doins packaging/common/f.e.i.s.appdata.xml
	einstalldocs
}
