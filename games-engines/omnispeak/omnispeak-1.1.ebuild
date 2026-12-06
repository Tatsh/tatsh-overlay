# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="A reimplementation of Commander Keen in Keen Dreams and Keen 4-6"
HOMEPAGE="https://github.com/sulix/omnispeak"
SRC_URI="https://github.com/sulix/omnispeak/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="GPL-2+"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libsdl2
	media-libs/libglvnd
"
RDEPEND="${DEPEND}"

src_install() {
	# Upstream CMake defines no install() rule; install the built binary
	# directly. Game data files are supplied by the user at runtime.
	dobin "${BUILD_DIR}/omnispeak"
	einstalldocs
}
