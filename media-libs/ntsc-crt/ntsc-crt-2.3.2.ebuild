# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic

DESCRIPTION="NTSC/CRT video signal encoding and decoding filter in integer C89"
HOMEPAGE="https://github.com/LMP88959/NTSC-CRT"
SRC_URI="https://github.com/LMP88959/NTSC-CRT/archive/refs/tags/v.${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/NTSC-CRT-v.${PV}"

LICENSE="NTSC-CRT"
SLOT="0"
KEYWORDS="~amd64"

src_configure() {
	# Pre-C99 pointer mismatches are hard errors under GCC 14+; downgrade.
	append-flags -fpermissive

	# LIVE pulls in PL3D-KC over the network via ExternalProject; keep it off
	# so only the standalone image filter is built.
	local mycmakeargs=(
		-DLIVE=OFF
		-DVIDEO=OFF
	)
	cmake_src_configure
}

src_install() {
	# Upstream forces the install prefix into the build tree and defines no
	# install() rules, so install the tool and the public headers by hand.
	dobin "${BUILD_DIR}/ntsc"
	doheader crt_*.h
	dodoc README.md controls.txt
}
