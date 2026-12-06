# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Reverse-engineered reimplementation of the game Shortline"
HOMEPAGE="https://github.com/konovalov-aleks/reSL"
SRC_URI="https://github.com/konovalov-aleks/reSL/archive/refs/tags/release-${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/reSL-release-${PV}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libsdl2
	media-libs/sdl2-image
"
RDEPEND="${DEPEND}"

src_configure() {
	# Without this upstream pulls SDL2 and SDL2_image via FetchContent.
	local mycmakeargs=(
		-DUSE_SYSTEM_SDL2=ON
	)
	cmake_src_configure
}

src_install() {
	# Upstream's install() dumps the binary AND all game resources into bindir.
	# Install the binary to /usr/bin and the resources (read from the working
	# directory at runtime) to /usr/share.
	dobin "${BUILD_DIR}/resl"
	insinto "/usr/share/${PN}"
	doins -r "${S}"/resources/*
	einstalldocs
}

pkg_postinst() {
	elog "reSL reads its resource files (RULES.TXT, demos) from the current"
	elog "working directory. Run it from ${EROOT}/usr/share/${PN}, or copy that"
	elog "directory's contents into your working directory. reSL also needs the"
	elog "original game executable passed as its first argument."
}
