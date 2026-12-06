# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Reverse-engineered reimplementation of Carmageddon (1997)"
HOMEPAGE="https://github.com/dethrace-labs/dethrace"
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-full.tar.xz"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="media-libs/libsdl2"
DEPEND="${RDEPEND}"

src_configure() {
	local mycmakeargs=(
		-DDETHRACE_WERROR=OFF
		-DDETHRACE_PLATFORM_SDL2=ON
	)
	cmake_src_configure
}

src_install() {
	dobin "${BUILD_DIR}/dethrace"
	einstalldocs
}
