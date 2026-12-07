# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools flag-o-matic

DESCRIPTION="Accuracy-focused NES/Famicom emulator with a GTK+ UI"
HOMEPAGE="https://github.com/perilsensitive/cxnes"
SRC_URI="https://github.com/perilsensitive/cxnes/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libsdl2
	media-libs/sdl2-image
	media-libs/sdl2-ttf
	virtual/opengl
	virtual/zlib
	x11-libs/gtk+:3
	x11-libs/libX11
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

PATCHES=(
	# check_directory_exists() calls lstat(path, ...) but its parameter is
	# named `name`; `path` is undeclared.
	"${FILESDIR}"/cxnes-check-directory-exists.patch
)

src_prepare() {
	default
	# No -Werror (project policy).
	sed -i 's/-Werror=format-security //' Makefile.am || die
	# A union member is named `bool`, which is a keyword under C23 (GCC's
	# current default); build as C17 where it is a plain identifier.
	# -fcommon: a global (modifier_names) is defined in a header without extern,
	# which the modern -fno-common default rejects as a multiple definition.
	append-cflags -std=gnu17 -fcommon
	eautoreconf
}
