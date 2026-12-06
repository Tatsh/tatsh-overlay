# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="High-performance, cross-platform Sega Dreamcast emulator"
HOMEPAGE="https://github.com/inolen/redream"
SRC_URI="https://github.com/inolen/redream/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

# SDL2 and all other dependencies are vendored under deps/.
DEPEND="media-libs/libglvnd"
RDEPEND="${DEPEND}"

src_prepare() {
	# Respect user flags; upstream forces -Werror which breaks on modern GCC
	# (e.g. -Werror=cast-function-type in the ARM7 core).
	sed -i -e 's/ -Werror//' CMakeLists.txt || die
	cmake_src_prepare
}

src_configure() {
	# The vendored SDL2 (2.0.x) generates Wayland protocol glue with the
	# system's modern wayland-scanner, which emits wl_proxy_marshal_flags, a
	# symbol this SDL2's dynamic loader does not wrap -> link failure. Build
	# SDL2 X11-only; Wayland sessions run it through XWayland.
	local mycmakeargs=(
		-DVIDEO_WAYLAND=OFF
	)
	cmake_src_configure
}

src_install() {
	# Upstream CMake defines no install() rule; UI assets are baked into the
	# binary via #include, so only the executable needs installing.
	dobin "${BUILD_DIR}/${PN}"
	einstalldocs
}
