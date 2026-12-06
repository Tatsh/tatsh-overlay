# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic multilib

DESCRIPTION="Accurate low-level N64 RDP graphics plugin for mupen64plus"
HOMEPAGE="https://github.com/ata4/angrylion-rdp-plus"
SRC_URI="https://github.com/ata4/angrylion-rdp-plus/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${P}"

# Upstream ships no LICENSE file and no license statement in any source header.
LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist mirror"

DEPEND="virtual/opengl"
RDEPEND="${DEPEND}"

src_configure() {
	# GCC 15+ no longer transitively includes <stdexcept>; parallel.cpp uses
	# std::runtime_error without including it.
	append-cxxflags -include stdexcept
	cmake_src_configure
}

src_install() {
	# Upstream CMake has no install() rule; this is a mupen64plus video plugin.
	exeinto "/usr/$(get_libdir)/mupen64plus"
	doexe "${BUILD_DIR}/mupen64plus-video-angrylion-plus.so"
	einstalldocs
}
