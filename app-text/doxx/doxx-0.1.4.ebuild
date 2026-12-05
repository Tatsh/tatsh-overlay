# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES=""

inherit cargo

DESCRIPTION="Terminal viewer for Microsoft Word (.docx) documents"
HOMEPAGE="https://github.com/bgreenwell/doxx"
SRC_URI="https://github.com/bgreenwell/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-crates.tar.xz"

LICENSE="MIT"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD Boost-1.0
	LGPL-3+ MIT MPL-2.0 UoI-NCSA Unicode-3.0 ZLIB
"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="app-arch/bzip2:=
	app-arch/xz-utils
	app-arch/zstd:="
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

QA_FLAGS_IGNORED="usr/bin/${PN}"

src_prepare() {
	default
	# Respect the user's optimisation and LTO settings.
	sed -e '/^\[profile.release\]/,/^$/{/^\(codegen-units\|lto\)/d}' -i Cargo.toml || die
}

src_configure() {
	export ZSTD_SYS_USE_PKG_CONFIG=1
	# bzip2-sys only uses the system library when pkg-config finds it, and
	# app-arch/bzip2 installs no bzip2.pc.
	mkdir -p "${T}/pkgconfig" || die
	cat > "${T}/pkgconfig/bzip2.pc" <<-EOF2 || die
		Name: bzip2
		Description: bzip2
		Version: 1.0.8
		Libs: -lbz2
		Cflags:
	EOF2
	export PKG_CONFIG_PATH="${T}/pkgconfig${PKG_CONFIG_PATH:+:${PKG_CONFIG_PATH}}"
	cargo_src_configure
}

src_install() {
	cargo_src_install
	dodoc README.md
}
