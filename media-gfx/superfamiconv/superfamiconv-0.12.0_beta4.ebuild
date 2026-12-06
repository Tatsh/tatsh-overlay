# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES=""

inherit cargo

MY_PV="${PV/_/-}"
MY_P="SuperFamiconv-${MY_PV}"

DESCRIPTION="Tile graphics converter for Super Nintendo development"
HOMEPAGE="https://github.com/Optiroc/SuperFamiconv"
SRC_URI="https://github.com/Optiroc/SuperFamiconv/archive/refs/tags/v${MY_PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-crates.tar.xz"
S="${WORKDIR}/${MY_P}"

LICENSE="MIT"
# Dependent crate licenses
LICENSE+=" 0BSD Apache-2.0 Unicode-3.0 Unlicense ZLIB"
SLOT="0"
KEYWORDS="~amd64"

QA_FLAGS_IGNORED="usr/bin/${PN}"

src_install() {
	cargo_src_install
	dodoc README.md
}
