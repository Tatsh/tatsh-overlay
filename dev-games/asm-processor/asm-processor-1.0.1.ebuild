# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	anyhow-1.0.94
	argp-0.4.0
	argp_derive-0.4.0
	array-init-2.1.0
	binrw-0.14.1
	binrw_derive-0.14.1
	bitflags-2.6.0
	bytemuck-1.20.0
	cfg-if-1.0.0
	either-1.13.0
	encoding_rs-0.8.35
	enum-map-2.7.3
	enum-map-derive-0.17.0
	getopts-0.2.21
	memchr-2.7.4
	owo-colors-3.5.0
	proc-macro2-1.0.92
	pulldown-cmark-0.9.6
	quote-1.0.37
	regex-lite-0.1.6
	shlex-1.3.0
	syn-1.0.109
	syn-2.0.90
	temp-dir-0.1.14
	unicase-2.8.0
	unicode-ident-1.0.14
	unicode-width-0.1.14
"

inherit cargo

DESCRIPTION="Embed MIPS assembly into IDO-compiled C for decompilation projects"
HOMEPAGE="https://github.com/simonlindholm/asm-processor"
SRC_URI="https://github.com/simonlindholm/${PN}/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
	${CARGO_CRATE_URIS}"
S="${WORKDIR}/${P}/rust"

LICENSE="Unlicense"
# Dependent crate licenses
LICENSE+=" Apache-2.0 BSD BSD-2 ISC MIT MPL-2.0 Unicode-DFS-2016 ZLIB"
SLOT="0"
KEYWORDS="~amd64"

QA_FLAGS_IGNORED="usr/bin/${PN}"

src_install() {
	cargo_src_install
	dodoc "${WORKDIR}/${P}"/README.md
	insinto "/usr/share/${PN}"
	doins "${WORKDIR}/${P}"/prelude.inc "${WORKDIR}/${P}"/asm_processor.py "${WORKDIR}/${P}"/build.py
}
