# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES=""

inherit cargo xdg

DESCRIPTION="Download PlayStation 3 game updates from Sony's servers"
HOMEPAGE="https://github.com/RainbowCookie32/rusty-psn"
SRC_URI="https://github.com/RainbowCookie32/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-crates.tar.xz"

LICENSE="MIT"
# Dependent crate licenses
LICENSE+=" 0BSD Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD BSD-2 BlueOak-1.0.0
	Boost-1.0 CC0-1.0 ISC LGPL-2.1+ MIT MIT-0 MPL-2.0 OFL-1.1 Unicode-3.0
	Unlicense WTFPL-2 ZLIB ubuntu-font-1.0"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libglvnd
	x11-libs/libxcb
	x11-libs/libxkbcommon
"
RDEPEND="${DEPEND}"

QA_FLAGS_IGNORED="usr/bin/${PN}"

src_install() {
	cargo_src_install
	dodoc README.md
}
