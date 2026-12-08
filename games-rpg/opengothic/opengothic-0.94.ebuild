# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic

DESCRIPTION="Open source reimplementation of Gothic 2: Night of the Raven (needs game data)"
HOMEPAGE="https://github.com/Try/OpenGothic"
# The tag archive lacks the submodules (the Tempest engine, ZenKit, dmusic);
# the bundled Bullet is left out for the system one.
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-full.tar.xz"

# Tempest bundles zlib, libpng, OpenAL Soft (LGPL-2), SPIRV-Cross and minivorbis.
LICENSE="MIT Apache-2.0 BSD LGPL-2 ZLIB libpng"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-libs/rapidjson
	media-libs/vulkan-loader
	sci-physics/bullet:=[threads]
	x11-libs/libX11
	x11-libs/libXcursor
"
RDEPEND="${DEPEND}"
BDEPEND="
	dev-util/glslang
	dev-util/vulkan-headers
"

PATCHES=( "${FILESDIR}/${PN}-system-bullet.patch" )

src_prepare() {
	# Unused tests and examples that declare CMake < 3.5.
	rm -r lib/Tempest/Tests lib/ZenKit/vendor/doctest/scripts/how_stuff_works \
		lib/ZenKit/vendor/doctest/examples/installed_doctest_cmake || die
	# System RapidJSON (header-only) and no -Werror.
	rm -r lib/rapidjson || die
	sed -i -e '/^include_directories(lib\/rapidjson\/include)$/d' \
		-e 's/ -Werror)/)/' CMakeLists.txt || die
	sed -i -e 's/ "-Werror"//' lib/{ZenKit,dmusic}/support/BuildSupport.cmake || die
	cmake_src_prepare
}

src_configure() {
	# The bundled SPIRV-Cross violates the One Definition Rule.
	filter-lto
	local mycmakeargs=(
		-DOPENGOTHIC_SYSTEM_BULLET=ON
		# Tempest is internal to the game.
		-DTEMPEST_BUILD_SHARED=OFF
	)
	cmake_src_configure
}

src_install() {
	dobin "${BUILD_DIR}"/opengothic/{Gothic2Notr,Spacer}
	dodoc README.md
}

pkg_postinst() {
	elog "OpenGothic needs a Gothic 2: Night of the Raven installation. Start it with"
	elog "  Gothic2Notr -g /path/to/Gothic2"
}
