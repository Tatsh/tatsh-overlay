# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES=""

inherit cargo

# npm publishes the module from this commit (gitHead of 0.1.10); the
# repository has no tags.
MY_COMMIT="ff575df61a72955bb4c5a961d844741f3745ee2f"

DESCRIPTION="Native Node.js addon of mdpdf, a Markdown to PDF converter"
HOMEPAGE="https://github.com/Mintplex-Labs/mdpdf"
SRC_URI="https://github.com/Mintplex-Labs/mdpdf/archive/${MY_COMMIT}.tar.gz -> mdpdf-${MY_COMMIT}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-crates.tar.xz"
S="${WORKDIR}/mdpdf-${MY_COMMIT}"

LICENSE="MIT"
# Embedded fonts
LICENSE+=" BitstreamVera OFL-1.1"
# Dependent crate licenses
LICENSE+=" 0BSD Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD BSD-2 Boost-1.0 CC0-1.0 ISC MPL-2.0
	Unicode-3.0 Unlicense ZLIB"
SLOT="0"
KEYWORDS="~amd64"

QA_FLAGS_IGNORED="usr/lib.*/node_modules/@mintplex-labs/.*"

src_prepare() {
	default
	# Respect the user's optimisation and LTO settings.
	sed -e '/^\[profile.release\]/,/^$/{/^\(opt-level\|lto\|codegen-units\|strip\)/d}' \
		-i Cargo.toml || die
}

src_compile() {
	cargo_src_compile --lib --features node
}

src_test() {
	cargo_src_test --lib
}

src_install() {
	# The npm platform package that @mintplex-labs/mdpdf loads.
	local dir
	dir="/usr/$(get_libdir)/node_modules/@mintplex-labs/mdpdf-linux-x64-gnu"
	exeinto "${dir}"
	newexe "$(cargo_target_dir)/libmdpdf.so" mdpdf.linux-x64-gnu.node
	insinto "${dir}"
	newins - package.json <<-EOF2
		{
		  "name": "@mintplex-labs/mdpdf-linux-x64-gnu",
		  "version": "${PV}",
		  "os": ["linux"],
		  "cpu": ["x64"],
		  "main": "mdpdf.linux-x64-gnu.node",
		  "license": "MIT"
		}
	EOF2
	dodoc README.md
}
