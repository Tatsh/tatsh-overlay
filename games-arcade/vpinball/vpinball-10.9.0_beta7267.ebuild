# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake desktop flag-o-matic xdg

MY_REV="${PV##*_beta}"
MY_HASH="6a54969e2"
MY_TAG="v${PV%_beta*}-${MY_REV}-${MY_HASH}"

# Pinned in platforms/config.sh and in the nested platforms/config.sh of libdmdutil, libzedmd,
# libserum and libvni. Dependencies that ::gentoo ships are taken from the system instead.
BGFX_CMAKE_PV="1.175.9677-624"
BGFX_SHA="46768e6623c921cdb743929bc3d7529f4945e67f"
CARGS_SHA="0698c3f90333446d0fc2745c1e9ce10dd4a9497a"
FREEIMAGE_SHA="ef35850f9a0beab7dfa3b7d5e68e2592988a7be7"
FRAMEUTIL_SHA="711ab21dcf9ad33d8db8339dfd3b1548bcc34cdb"
FRAMEUTIL_VNI_SHA="28f2bae0dabcbd5c599e6f62211f009e078c1f96"
LIBALTSOUND_SHA="36e4a5442a06be1e4d9cff11e8e323ef0d959b83"
LIBDMDUTIL_SHA="6b8f711a5346cf2e70562872ebc1a57b210906df"
LIBDOF_SHA="087c636eb8d3c97596757f3c2f3df56514263507"
LIBPUPDMD_SHA="64f98eab4713d6c20e11dc552a3147e6de90635d"
LIBSERUM_SHA="295cba2a752eda790cb53c28a5fd6419897bf395"
LIBSPATIALAUDIO_SHA="d149ed9744fd399b835c6f2920511f8cbcfce5ea"
LIBVNI_SHA="c878f7dbfd9e9cec33bcbf0e896f1188a01933b8"
LIBWINEVBS_SHA="47d6341ecb9e6e78ee0a8bdfa22b253a111a4345"
LIBZEDMD_SHA="ed69d499d87d4d328bd328773cc6bbd3dadd64c3"
PINMAME_GAMEDEFS_SHA="47f78fea24a3a8750984c1126454708956d3bf55"
PINMAME_MEMMAPS_SHA="62075eb72c6a6fbf158f9dc0b2e181a27417acd4"
PINMAME_SHA="22e78fd5d1a800ca4e12eb5caccbc47fc257d6b3"
SOCKPP_SHA="e6c4688a576d95f42dd7628cefe68092f6c5cd0f"

DESCRIPTION="Visual Pinball X, a pinball table simulator and editor"
HOMEPAGE="https://github.com/vpinball/vpinball"
SRC_URI="https://github.com/vpinball/vpinball/archive/refs/tags/${MY_TAG}.tar.gz -> ${P}.tar.gz
	https://github.com/bkaradzic/bgfx.cmake/releases/download/v${BGFX_CMAKE_PV}/bgfx.cmake.v${BGFX_CMAKE_PV}.tar.gz
	https://github.com/vpinball/bgfx/archive/${BGFX_SHA}.tar.gz -> bgfx-${BGFX_SHA}.tar.gz
	https://github.com/likle/cargs/archive/${CARGS_SHA}.tar.gz -> cargs-${CARGS_SHA}.tar.gz
	https://github.com/toxieainc/freeimage/archive/${FREEIMAGE_SHA}.tar.gz -> freeimage-${FREEIMAGE_SHA}.tar.gz
	https://github.com/PPUC/libframeutil/archive/${FRAMEUTIL_SHA}.tar.gz -> libframeutil-${FRAMEUTIL_SHA}.tar.gz
	https://github.com/PPUC/libframeutil/archive/${FRAMEUTIL_VNI_SHA}.tar.gz
	-> libframeutil-${FRAMEUTIL_VNI_SHA}.tar.gz
	https://github.com/vpinball/libaltsound/archive/${LIBALTSOUND_SHA}.tar.gz
	-> libaltsound-${LIBALTSOUND_SHA}.tar.gz
	https://github.com/vpinball/libdmdutil/archive/${LIBDMDUTIL_SHA}.tar.gz -> libdmdutil-${LIBDMDUTIL_SHA}.tar.gz
	https://github.com/vpinball/libdof/archive/${LIBDOF_SHA}.tar.gz -> libdof-${LIBDOF_SHA}.tar.gz
	https://github.com/PPUC/libpupdmd/archive/${LIBPUPDMD_SHA}.tar.gz -> libpupdmd-${LIBPUPDMD_SHA}.tar.gz
	https://github.com/PPUC/libserum/archive/${LIBSERUM_SHA}.tar.gz -> libserum-${LIBSERUM_SHA}.tar.gz
	https://github.com/videolan/libspatialaudio/archive/${LIBSPATIALAUDIO_SHA}.tar.gz
	-> libspatialaudio-${LIBSPATIALAUDIO_SHA}.tar.gz
	https://github.com/PPUC/libvni/archive/${LIBVNI_SHA}.tar.gz -> libvni-${LIBVNI_SHA}.tar.gz
	https://github.com/vpinball/libwinevbs/archive/${LIBWINEVBS_SHA}.tar.gz -> libwinevbs-${LIBWINEVBS_SHA}.tar.gz
	https://github.com/PPUC/libzedmd/archive/${LIBZEDMD_SHA}.tar.gz -> libzedmd-${LIBZEDMD_SHA}.tar.gz
	https://github.com/vpinball/pinmame-game-defs/archive/${PINMAME_GAMEDEFS_SHA}.tar.gz
	-> pinmame-game-defs-${PINMAME_GAMEDEFS_SHA}.tar.gz
	https://github.com/tomlogic/pinball-memory-maps/archive/${PINMAME_MEMMAPS_SHA}.tar.gz
	-> pinball-memory-maps-${PINMAME_MEMMAPS_SHA}.tar.gz
	https://github.com/vpinball/pinmame/archive/${PINMAME_SHA}.tar.gz -> pinmame-${PINMAME_SHA}.tar.gz
	https://github.com/fpagliughi/sockpp/archive/${SOCKPP_SHA}.tar.gz -> sockpp-${SOCKPP_SHA}.tar.gz"
S="${WORKDIR}/${PN}-${MY_TAG#v}"

LICENSE="GPL-3+ XMAME BSD BSD-2 CC0-1.0 DbCL-1.0 FIPL-1.0 GPL-2 GPL-3 LGPL-2.1+ MIT ODbL-1.0"
SLOT="0"
KEYWORDS="~amd64"
IUSE="openxr"

DEPEND="dev-embedded/libftdi:1
	dev-libs/hidapi
	dev-libs/libserialport
	dev-libs/libusb:1
	>=media-libs/libsdl3-3.4.22
	media-libs/libmysofa
	media-libs/libogg
	media-libs/opus
	media-libs/opusfile
	media-libs/sdl3-image
	media-libs/sdl3-ttf
	>=media-video/ffmpeg-8:=
	virtual/zlib:=
	openxr? ( media-libs/openxr-loader )"
RDEPEND="${DEPEND}"
BDEPEND="sys-devel/bison"

src_prepare() {
	cmake_src_prepare

	# Upstream CI fills these in from git.
	sed -i -e "s/^#define GIT_REVISION .*/#define GIT_REVISION ${MY_REV}/" \
		-e "s/^#define GIT_SHA .*/#define GIT_SHA      \"${MY_HASH}\"/" src/core/git_version.h || die

	# No -Werror, and no LTO/IPO forced over the user's flags.
	sed -i -e '/-Werror=return-local-addr/d' CMakeLists.txt || die
	sed -i -e '/CMAKE_INTERPROCEDURAL_OPTIMIZATION_/d' \
		"${WORKDIR}/pinmame-${PINMAME_SHA}/cmake/libpinmame/CMakeLists.txt" || die
	sed -i -e 's/if(HAVE_IPO)/if(FALSE)/' "${WORKDIR}/libwinevbs-${LIBWINEVBS_SHA}/CMakeLists.txt" || die
	sed -i -e 's/ -Werror//' "${WORKDIR}/cargs-${CARGS_SHA}/cmake/EnableWarnings.cmake" || die

	# bgfx.cmake builds the vpinball fork of bgfx, as platforms/linux-x64/external.sh does.
	rm -r "${WORKDIR}/bgfx.cmake/bgfx" || die
	mv "${WORKDIR}/bgfx-${BGFX_SHA}" "${WORKDIR}/bgfx.cmake/bgfx" || die
	cp "${WORKDIR}/pinmame-${PINMAME_SHA}/cmake/libpinmame/CMakeLists.txt" "${WORKDIR}/pinmame-${PINMAME_SHA}/" || die
}

# Configure and build one bundled dependency in ${WORKDIR}/<dir>_build.
vpx_dep() {
	local dir=$1
	shift
	local mycmakeargs=( "$@" )
	CMAKE_USE_DIR="${WORKDIR}/${dir}" BUILD_DIR="${WORKDIR}/${dir}_build" cmake_src_configure
	CMAKE_USE_DIR="${WORKDIR}/${dir}" BUILD_DIR="${WORKDIR}/${dir}_build" cmake_src_compile
}

src_configure() {
	:
}

# bgfx bundles two copies of the SPIR-V headers (glslang and spirv-cross), which LTO turns into
# One Definition Rule violations.
vpx_bgfx() {
	local CFLAGS="${CFLAGS}" CXXFLAGS="${CXXFLAGS}" LDFLAGS="${LDFLAGS}"
	filter-lto
	vpx_dep bgfx.cmake -DBGFX_LIBRARY_TYPE=SHARED -DBGFX_BUILD_TOOLS=OFF -DBGFX_BUILD_EXAMPLES=OFF \
		-DBGFX_CONFIG_MULTITHREADED=ON -DBGFX_CONFIG_MAX_FRAME_BUFFERS=256
	local mycmakeargs=( -DBGFX_BUILD_TOOLS=ON -DBGFX_BUILD_TOOLS_SHADER=ON -DBGFX_BUILD_TOOLS_BIN2C=OFF
		-DBGFX_BUILD_TOOLS_GEOMETRY=OFF -DBGFX_BUILD_TOOLS_TEXTURE=OFF -DBGFX_BUILD_EXAMPLES=OFF )
	CMAKE_USE_DIR="${WORKDIR}/bgfx.cmake" BUILD_DIR="${WORKDIR}/bgfx-tools_build" cmake_src_configure
	CMAKE_USE_DIR="${WORKDIR}/bgfx.cmake" BUILD_DIR="${WORKDIR}/bgfx-tools_build" cmake_build shaderc
}

src_compile() {
	local w="${WORKDIR}" common=( -DPLATFORM=linux -DARCH=x64 -DBUILD_STATIC=OFF )

	vpx_bgfx

	vpx_dep "freeimage-${FREEIMAGE_SHA}" "${common[@]}"
	vpx_dep "pinmame-${PINMAME_SHA}" "${common[@]}"
	vpx_dep "libwinevbs-${LIBWINEVBS_SHA}" -DPLATFORM=linux -DARCH=x64
	vpx_dep "libspatialaudio-${LIBSPATIALAUDIO_SHA}" -DBUILD_SHARED_LIBS=OFF -DBUILD_TESTING=OFF \
		-DCMAKE_POSITION_INDEPENDENT_CODE=ON -DMYSOFA_INCLUDE_DIRS="${ESYSROOT}/usr/include" \
		-DMYSOFA_LIBRARIES="${ESYSROOT}/usr/$(get_libdir)/libmysofa.so"

	# libzedmd and libdmdutil expect their dependencies staged in their own third-party trees.
	vpx_dep "cargs-${CARGS_SHA}" -DBUILD_SHARED_LIBS=ON
	vpx_dep "sockpp-${SOCKPP_SHA}"
	local z="${w}/libzedmd-${LIBZEDMD_SHA}"
	mkdir -p "${z}"/third-party/{include,runtime-libs/linux/x64} || die
	cp "${w}/cargs-${CARGS_SHA}/include/cargs.h" "${w}/libframeutil-${FRAMEUTIL_SHA}"/include/* \
		"${z}/third-party/include/" || die
	cp -R "${w}/sockpp-${SOCKPP_SHA}/include/sockpp" "${z}/third-party/include/" || die
	cp -a "${w}/cargs-${CARGS_SHA}_build/libcargs.so" "${w}/sockpp-${SOCKPP_SHA}_build"/libsockpp.so* \
		"${z}/third-party/runtime-libs/linux/x64/" || die
	vpx_dep "libzedmd-${LIBZEDMD_SHA}" "${common[@]}" -DBUILD_SHARED=ON

	local d="${w}/libdmdutil-${LIBDMDUTIL_SHA}"
	mkdir -p "${d}"/third-party/{include,runtime-libs/linux/x64} || die
	cp "${z}/src/ZeDMD.h" "${z}"/third-party/include/{cargs.h,FrameUtil.h} "${d}/third-party/include/" || die
	cp -R "${z}"/third-party/include/{komihash,sockpp} "${d}/third-party/include/" || die
	cp -a "${z}"/third-party/runtime-libs/linux/x64/* "${z}_build"/libzedmd.so* \
		"${d}/third-party/runtime-libs/linux/x64/" || die
	vpx_dep "libdmdutil-${LIBDMDUTIL_SHA}" "${common[@]}" -DENABLE_SERUM=OFF -DENABLE_VNI=OFF -DENABLE_PUP=OFF

	mkdir -p "${w}/libserum-${LIBSERUM_SHA}/third-party/include" \
		"${w}/libvni-${LIBVNI_SHA}/third-party/include" || die
	cp "${w}/libframeutil-${FRAMEUTIL_SHA}"/include/* "${w}/libserum-${LIBSERUM_SHA}/third-party/include/" || die
	cp "${w}/libframeutil-${FRAMEUTIL_VNI_SHA}"/include/* "${w}/libvni-${LIBVNI_SHA}/third-party/include/" || die
	vpx_dep "libserum-${LIBSERUM_SHA}" "${common[@]}" -DBUILD_SHARED=ON
	vpx_dep "libpupdmd-${LIBPUPDMD_SHA}" "${common[@]}" -DBUILD_SHARED=ON
	vpx_dep "libvni-${LIBVNI_SHA}" "${common[@]}" -DBUILD_SHARED=ON
	vpx_dep "libaltsound-${LIBALTSOUND_SHA}" "${common[@]}"
	vpx_dep "libdof-${LIBDOF_SHA}" "${common[@]}" -DPOST_BUILD_COPY_EXT_LIBS=OFF

	vpx_stage
	local mycmakeargs=(
		"-DENABLE_XR=$(usex openxr)"
		-DPOST_BUILD_COPY_EXT_LIBS=OFF
		-DSYSTEM_LIBS_LIB_DIR="${ESYSROOT}/usr/$(get_libdir)"
		-DSYSTEM_LIBS_INCLUDE_DIR="${ESYSROOT}/usr/include"
		-DUSE_SYSTEM_LIBS=ON
	)
	cmake_src_configure
	cmake_src_compile
}

# Stage the bundled outputs into third-party/ as the copy section of
# platforms/linux-x64/external.sh does, minus everything taken from the system.
vpx_stage() {
	local w="${WORKDIR}" t="${S}/third-party"
	local r="${t}/runtime-libs/linux-x64" b="${t}/build-libs/linux-x64" i="${t}/include"
	mkdir -p "${r}" "${b}" "${t}"/{tools/linux-x64,memmaps,gamedefs} "${i}"/{pinmame,spatialaudio} \
		"${i}"/libwinevbs/{wine,atl}/include || die

	cp -a "${w}/freeimage-${FREEIMAGE_SHA}_build"/libfreeimage.so* "${r}" || die
	cp "${w}/freeimage-${FREEIMAGE_SHA}/Source/FreeImage.h" "${i}" || die

	cp "${w}/bgfx.cmake_build/cmake/bgfx/libbgfx.so" "${r}" || die
	cp "${w}/bgfx.cmake_build/cmake/bimg/libbimg_encode.a" "${b}" || die
	cp "${w}/bgfx-tools_build/cmake/bgfx/shaderc" "${t}/tools/linux-x64/" || die
	cp -R "${w}"/bgfx.cmake/{bgfx/include/bgfx,bimg/include/bimg,bx/include/bx} "${i}" || die

	local p="${w}/pinmame-${PINMAME_SHA}"
	cp -a "${p}_build"/libpinmame.so* "${r}" || die
	cp "${p}"/src/libpinmame/{libpinmame.h,PinMAMEPlugin.h} "${i}/pinmame" || die
	cp -R "${w}/pinball-memory-maps-${PINMAME_MEMMAPS_SHA}"/{index.json,maps,platforms} "${t}/memmaps/" || die
	cp -R "${w}/pinmame-game-defs-${PINMAME_GAMEDEFS_SHA}"/{catalog,machines,controllers} "${t}/gamedefs/" || die

	local d="${w}/libdmdutil-${LIBDMDUTIL_SHA}"
	cp -a "${d}_build"/libdmdutil.so* "${d}"/third-party/runtime-libs/linux/x64/* "${r}" || die
	cp -R "${d}/include/DMDUtil" "${d}/third-party/include/ZeDMD.h" "${i}" || die

	cp -a "${w}/libserum-${LIBSERUM_SHA}_build"/libserum.so* "${r}" || die
	cp "${w}/libserum-${LIBSERUM_SHA}"/src/{serum.h,serum-decode.h} "${i}" || die
	cp -a "${w}/libpupdmd-${LIBPUPDMD_SHA}_build"/libpupdmd.so* "${r}" || die
	cp "${w}/libpupdmd-${LIBPUPDMD_SHA}/src/pupdmd.h" "${i}" || die
	cp -a "${w}/libvni-${LIBVNI_SHA}_build"/libvni.so* "${r}" || die
	cp "${w}/libvni-${LIBVNI_SHA}/src/vni.h" "${i}" || die
	cp -a "${w}/libaltsound-${LIBALTSOUND_SHA}_build"/libaltsound.so* "${r}" || die
	cp "${w}/libaltsound-${LIBALTSOUND_SHA}/src/altsound.h" "${i}" || die
	cp -a "${w}/libdof-${LIBDOF_SHA}_build"/libdof.so* "${r}" || die
	cp -R "${w}/libdof-${LIBDOF_SHA}/include/DOF" "${i}" || die

	local v="${w}/libwinevbs-${LIBWINEVBS_SHA}"
	cp -a "${v}_build"/libwinevbs.so* "${r}" || die
	cp "${v}/include/libwinevbs.h" "${i}/libwinevbs/" || die
	cp -R "${v}"/wine/include/. "${i}/libwinevbs/wine/include/" || die
	cp -R "${v}"/atl/include/. "${i}/libwinevbs/atl/include/" || die

	local a="${w}/libspatialaudio-${LIBSPATIALAUDIO_SHA}"
	cp "${a}_build/libspatialaudio.a" "${b}" || die
	cp -R "${a}"/include/*.h "${a}"/include/{adm,dsp,hrtf,kiss_fft} \
		"${a}_build/include/SpatialaudioConfig.h" "${i}/spatialaudio" || die
}

src_install() {
	local dest bd="${S}_build" r="${S}/third-party/runtime-libs/linux-x64"
	dest="/usr/$(get_libdir)/${PN}"
	exeinto "${dest}"
	doexe "${bd}/VPinballX_BGFX"
	insinto "${dest}"
	doins -r "${bd}/plugins"
	# The executable and each plugin load their private libraries through $ORIGIN.
	cp -a "${r}"/{libbgfx.so,libfreeimage.so*,libwinevbs.so*} "${ED}${dest}/" || die
	local -A plugin_libs=(
		[altsound]="libaltsound.so*"
		[dmdutil]="libdmdutil.so* libzedmd.so* libsockpp.so* libcargs.so"
		[dof]="libdof.so*"
		[pinmame]="libpinmame.so*"
		[pup]="libpupdmd.so*"
		[serum]="libserum.so*"
		[vni]="libvni.so*"
	)
	local plugin lib
	for plugin in "${!plugin_libs[@]}"; do
		for lib in ${plugin_libs[${plugin}]}; do
			# shellcheck disable=SC2086
			cp -a "${r}"/${lib} "${ED}${dest}/plugins/${plugin}/" || die
		done
	done
	find "${ED}${dest}/plugins" -name '*.so*' -type f -exec chmod 0755 {} + || die

	# Read-only data lives in /usr/share; the application looks for it beside the executable.
	insinto "/usr/share/${PN}"
	doins -r "${bd}"/{assets,scripts,docs}
	local dir
	for dir in assets scripts docs; do
		dosym -r "/usr/share/${PN}/${dir}" "${dest}/${dir}"
	done
	dosym -r "${dest}/VPinballX_BGFX" /usr/bin/vpinball

	newicon -s 1024 apps/ios/VPinball/Assets.xcassets/AppIcon.appiconset/Icon-Light-1024x1024.png vpinball.png
	make_desktop_entry vpinball "Visual Pinball X" vpinball "Game;ArcadeGame;"
}

pkg_postinst() {
	xdg_pkg_postinst
	elog "Settings are stored in ~/.local/share/VPinballX/${PV%.*}/. Keep each table in its own"
	elog "folder with its companion files; see ${EROOT}/usr/share/${PN}/docs/FileLayout.md."
}
