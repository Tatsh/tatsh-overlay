# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.94.0"

CRATES=""

inherit cargo

DESCRIPTION="Rom organizer and manager, with 1G1R and ROM verification support"
HOMEPAGE="https://github.com/alucryd/oxyromon"
SRC_URI="https://github.com/alucryd/${PN}/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-crates.tar.xz"

LICENSE="GPL-3+"
# Dependent crate licenses
LICENSE+=" 0BSD Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD BSD-2 Boost-1.0
	CC0-1.0 CDLA-Permissive-2.0 ISC LGPL-2.1+ MIT MIT-0 MPL-2.0 Unicode-3.0
	Unlicense ZLIB BZIP2"
SLOT="0"
KEYWORDS="~amd64"

QA_FLAGS_IGNORED="usr/bin/${PN}"

src_install() {
	cargo_src_install
	dodoc README.md
}
