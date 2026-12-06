# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES=""

inherit cargo

DESCRIPTION="Terminal-based API client for testing HTTP requests"
HOMEPAGE="https://github.com/wllfaria/hac"
SRC_URI="https://github.com/wllfaria/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-crates.tar.xz"

LICENSE="MIT"
LICENSE+=" 0BSD Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD BSD-2 Boost-1.0 ISC MIT MPL-2.0 Unicode-DFS-2016 Unlicense ZLIB"
SLOT="0"
KEYWORDS="~amd64"

QA_FLAGS_IGNORED="usr/bin/${PN}"

src_install() {
	# Top-level Cargo.toml is a virtual workspace manifest; the hac binary lives
	# in the hac-client member (the workspace default-member).
	cargo_src_install --path hac-client
	dodoc README.md
}
