# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Game Boy, Game Boy Color and Game Boy Advance emulator"
HOMEPAGE="https://github.com/shonumi/gbe-plus"
SRC_URI="https://github.com/shonumi/gbe-plus/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libglvnd
	media-libs/libsdl2
	media-libs/sdl2-net
"
RDEPEND="${DEPEND}"

src_configure() {
	local mycmakeargs=(
		-DQT_GUI=OFF
		-DUSE_NETPLAY=ON
		-DUSE_OGL=ON
	)
	cmake_src_configure
}

src_install() {
	# Upstream installs data into the build user's ~/.gbe_plus and chowns it;
	# install the assets system-wide instead and let users seed their home.
	dobin "${BUILD_DIR}/src/gbe_plus"
	insinto "/usr/share/${PN}"
	doins "${S}/src/gbe.ini"
	doins -r "${S}/src/data"
	einstalldocs
}

pkg_postinst() {
	elog "gbe_plus reads per-user data from ~/.gbe_plus/. Seed it from the"
	elog "bundled assets on first use:"
	elog "    mkdir -p ~/.gbe_plus"
	elog "    cp -r /usr/share/${PN}/data /usr/share/${PN}/gbe.ini ~/.gbe_plus/"
}
