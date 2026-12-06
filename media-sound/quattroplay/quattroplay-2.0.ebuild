# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit flag-o-matic toolchain-funcs

DESCRIPTION="Namco System 2 and NA-1/2 sound chip emulator and music player"
HOMEPAGE="https://github.com/superctr/QuattroPlay"
SRC_URI="https://github.com/superctr/QuattroPlay/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/QuattroPlay-${PV}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="media-libs/libsdl2"
RDEPEND="${DEPEND}"

src_prepare() {
	default
	# Respect user flags: the Makefile resets CFLAGS/LDFLAGS to empty with ':='
	# (discarding portage's env, including -std=gnu17) before appending its own
	# -DRELEASE. Turn the empty resets into '?=' so the environment survives.
	sed -i \
		-e 's/^CFLAGS   :=$/CFLAGS   ?=/' \
		-e 's/^CFLAGS   := -O3 -g0 -DRELEASE/CFLAGS   += -DRELEASE/' \
		-e 's/^LDFLAGS  :=$/LDFLAGS  ?=/' \
		Makefile || die
}

src_compile() {
	# Unprototyped () declarations (e.g. ini_readnext) are rejected under the
	# C23 default where () means (void); build as C17. -fcommon restores
	# tentative-definition merging for the header-defined globals (ini_error,
	# fileio_error) that GCC's -fno-common default rejects as multiply defined.
	append-flags -std=gnu17 -fcommon
	emake CC="$(tc-getCC)" CXX="$(tc-getCXX)" LD="$(tc-getCXX)"
}

src_install() {
	insinto "/usr/share/${PN}"
	doins -r ini
	exeinto "/usr/share/${PN}"
	doexe bin/QuattroPlay
	# QuattroPlay reads its ini/ game definitions and a roms/ directory from
	# the current working directory, so run it from a writable per-user dir
	# with the read-only ini set symlinked in. Users drop MAME-style ROM sets
	# under roms/ there.
	cat > "${T}/${PN}" <<-EOF || die
		#!/bin/sh
		d="\${XDG_DATA_HOME:-\${HOME}/.local/share}/${PN}"
		mkdir -p "\${d}/roms" || exit 1
		[ -e "\${d}/ini" ] || ln -s /usr/share/${PN}/ini "\${d}/ini"
		cd "\${d}" || exit 1
		exec /usr/share/${PN}/QuattroPlay "\$@"
	EOF
	dobin "${T}/${PN}"
	einstalldocs
}
