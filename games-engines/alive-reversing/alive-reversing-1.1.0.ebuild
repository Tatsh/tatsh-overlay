# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Reverse-engineered reimplementation of Abe's Oddysee and Exoddus"
HOMEPAGE="https://github.com/AliveTeam/alive_reversing"
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-full.tar.xz"
S="${WORKDIR}/${PN}-${PV}"

# Upstream ships no license file; redistribution terms are unconfirmed.
LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist mirror"

RDEPEND="media-libs/libsdl3"
DEPEND="${RDEPEND}"

src_configure() {
	local mycmakeargs=(
		-DUSE_SDL3=ON
		# The project relies on its precompiled header (pch_shared.h) to make the
		# logger.hpp macros visible across ~90 sources; the eclass disables PCH
		# by default, so re-enable it.
		-DCMAKE_DISABLE_PRECOMPILE_HEADERS=OFF
		# The in-tree helper libs (EasyLogging++, relive_api, ...) have no install
		# rule; build them static so relive links them in rather than needing
		# uninstalled .so files at runtime.
		-DBUILD_SHARED_LIBS=OFF
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	# The gtest-based tools are test harnesses, not shipped programs.
	rm -f "${ED}/usr/bin/relive_api_unit_test" \
		"${ED}/usr/bin/relive_api_integration_test" || die
	# .desktop Icon keys must not carry a file extension.
	sed -i -E 's/^Icon=relive\.png$/Icon=relive/' \
		"${ED}"/usr/share/applications/relive-a[eo].desktop || die
}
