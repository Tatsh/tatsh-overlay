# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
"
RUST_MIN_VER="1.95.0"

inherit cargo

DESCRIPTION="Native Node.js addon of LanceDB, the serverless vector database"
HOMEPAGE="https://lancedb.com/ https://github.com/lancedb/lancedb"
SRC_URI="https://github.com/lancedb/lancedb/archive/refs/tags/v${PV}.tar.gz -> lancedb-${PV}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-crates.tar.xz"
S="${WORKDIR}/lancedb-${PV}"

LICENSE="Apache-2.0"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD Boost-1.0
	CC0-1.0 CDDL CDLA-Permissive-2.0 ISC MIT MPL-2.0 MPL-2.0 Unicode-3.0
	ZLIB
"
SLOT="0"
KEYWORDS="~amd64"
# The tests need cloud storage services.
RESTRICT="test"

DEPEND="app-arch/zstd:="
RDEPEND="${DEPEND}"
# lance's build scripts compile protobuf definitions with protoc.
BDEPEND="dev-libs/protobuf
	virtual/pkgconfig"

QA_FLAGS_IGNORED="usr/lib.*/node_modules/@lancedb/.*"

src_configure() {
	export ZSTD_SYS_USE_PKG_CONFIG=1
	cargo_src_configure
}

src_compile() {
	cargo_src_compile -p lancedb-nodejs
}

src_install() {
	# The npm platform package that the JavaScript loader of @lancedb/lancedb
	# looks for.
	local dir
	dir="/usr/$(get_libdir)/node_modules/@lancedb/lancedb-linux-x64-gnu"
	exeinto "${dir}"
	newexe "$(cargo_target_dir)/liblancedb_nodejs.so" lancedb.linux-x64-gnu.node
	insinto "${dir}"
	newins - package.json <<-EOF2
		{
		  "name": "@lancedb/lancedb-linux-x64-gnu",
		  "version": "${PV}",
		  "os": ["linux"],
		  "cpu": ["x64"],
		  "main": "lancedb.linux-x64-gnu.node",
		  "license": "Apache-2.0"
		}
	EOF2
	dodoc README.md
}
