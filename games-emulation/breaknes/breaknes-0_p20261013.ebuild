# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

MY_COMMIT="215ab82e5ebaeab59312bbe8b38f03ea5429ce39"
DESCRIPTION="Cycle-accurate NES/Famicom and chip-level emulator"
HOMEPAGE="https://github.com/emu-russia/breaknes"
SRC_URI="https://github.com/emu-russia/breaknes/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/breaknes-${MY_COMMIT}"

LICENSE="CC0-1.0"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="media-libs/libsdl2"
RDEPEND="${DEPEND}"

# ISSUE: no versioned upstream release (tags are unrelated tools such as
# breakasm/ppu-player), so this pins a dated commit snapshot. The main GUI is
# Windows-only (WinForms); only the BreaknesSDL target builds on Linux and its
# CMake wiring needs verification. Skeleton only.

src_install() {
	# Upstream CMake has no install() rule; install the built SDL binary.
	dobin "${BUILD_DIR}/breaknes"
	einstalldocs
}
