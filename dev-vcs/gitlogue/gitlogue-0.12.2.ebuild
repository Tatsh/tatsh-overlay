# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES=""

inherit cargo

DESCRIPTION="Cinematic terminal screensaver that replays Git commits"
HOMEPAGE="https://github.com/unhappychoice/gitlogue"
SRC_URI="https://github.com/unhappychoice/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-crates.tar.xz"

LICENSE="ISC"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 MIT MPL-2.0 Unicode-3.0 Unicode-DFS-2016 WTFPL-2 ZLIB
"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="dev-libs/libgit2:=
	virtual/zlib:="
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

QA_FLAGS_IGNORED="usr/bin/${PN}"

src_prepare() {
	default
	# Use the system libgit2.
	sed -e 's/, features = \["vendored-openssl", "vendored-libgit2"\]//' -i Cargo.toml || die
}

src_configure() {
	export LIBGIT2_NO_VENDOR=1
	cargo_src_configure
}

src_install() {
	cargo_src_install
	dodoc README.md
}
