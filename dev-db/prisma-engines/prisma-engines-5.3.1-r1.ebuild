# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES=""

declare -A GIT_CRATES=(
	[barrel]='https://github.com/prisma/barrel;4e84cf3d5013b4c92eb81d7ba90cd1c1c01c6805;barrel-%commit%'
	[graphql-parser]='https://github.com/prisma/graphql-parser;6a3f58bd879065588e710cb02b5bd30c1ce182c3;graphql-parser-%commit%'
	[mysql_async]='https://github.com/prisma/mysql_async;dad187b50dc7e8ce2b61fec126822e8e172a9c8a;mysql_async-%commit%'
	[postgres-native-tls]='https://github.com/prisma/rust-postgres;429e76047f28e64761ad63bc6cc9335c3d3337b5;rust-postgres-%commit%/postgres-native-tls'
	[postgres-protocol]='https://github.com/prisma/rust-postgres;429e76047f28e64761ad63bc6cc9335c3d3337b5;rust-postgres-%commit%/postgres-protocol'
	[postgres-types]='https://github.com/prisma/rust-postgres;429e76047f28e64761ad63bc6cc9335c3d3337b5;rust-postgres-%commit%/postgres-types'
	[tokio-postgres]='https://github.com/prisma/rust-postgres;429e76047f28e64761ad63bc6cc9335c3d3337b5;rust-postgres-%commit%/tokio-postgres'
)

inherit cargo edo

# The commit @prisma/engines-version 5.3.1 names; the client checks it.
ENGINES_COMMIT="61e140623197a131c2a6189271ffee05a7aa9a59"
# openssl-sys 0.9.91 rejects OpenSSL 4, so the engines link against dev-libs/openssl-compat:3,
# which installs no headers. These come from the same release, configured but not built.
OPENSSL_PV="3.6.5"

DESCRIPTION="Prisma's database engines"
HOMEPAGE="https://github.com/prisma/prisma-engines"
SRC_URI="https://github.com/prisma/prisma-engines/archive/${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-crates.tar.xz
	https://github.com/openssl/openssl/releases/download/openssl-${OPENSSL_PV}/openssl-${OPENSSL_PV}.tar.gz
	${CARGO_CRATE_URIS}"

LICENSE="Apache-2.0"
# Dependent crate licenses
LICENSE+=" 0BSD Apache-2.0-with-LLVM-exceptions BSD BSD-2 Boost-1.0 CC0-1.0 ISC MIT MPL-2.0
	openssl Unicode-DFS-2016 Unlicense ZLIB"
SLOT="0"
KEYWORDS="~amd64"
# The tests need live database servers.
RESTRICT="test"

DEPEND="dev-libs/openssl-compat:3
	virtual/zlib"
RDEPEND="${DEPEND}"
BDEPEND="dev-lang/perl
	virtual/pkgconfig"

QA_FLAGS_IGNORED="usr/bin/schema-engine usr/lib.*/prisma-engines/.*"

PATCHES=(
	"${FILESDIR}/${PN}-ambiguous-globs.patch"
)

src_prepare() {
	default
	# time 0.3.25 does not build with Rust 1.80 and newer.
	cp "${FILESDIR}/${PN}-Cargo.lock" Cargo.lock || die
	# The build scripts ask git for the commit hash.
	find . -name build.rs -exec sed -e \
		"s|Command::new(\"git\").args(\\[\"rev-parse\", \"HEAD\"\\])|Command::new(\"echo\").arg(\"${ENGINES_COMMIT}\")|" \
		-i {} + || die
	# No warnings as errors, and respect the user's optimisation and LTO settings.
	sed -e 's/#!\[deny(unsafe_code, warnings, /#![deny(unsafe_code, /' \
		-i libs/user-facing-errors/src/lib.rs || die
	sed -e '/^\[profile.release\]/,/^\[/{/^\(lto\|codegen-units\|opt-level\)/d}' -i Cargo.toml || die
}

src_configure() {
	# Only the generated headers are needed. Features the compat library may lack depending on its
	# USE flags are disabled, so the bindings never use symbols it does not have.
	pushd "${WORKDIR}/openssl-${OPENSSL_PV}" > /dev/null || die
	edo perl Configure linux-x86_64 no-docs no-tests no-rfc3779 no-sctp no-weak-ssl-ciphers no-zlib
	emake build_generated
	popd > /dev/null || die
	export OPENSSL_INCLUDE_DIR="${WORKDIR}/openssl-${OPENSSL_PV}/include"

	# Link against the compat libraries rather than the OpenSSL 4 libssl.so and libcrypto.so.
	export OPENSSL_LIB_DIR="${T}/openssl-compat"
	mkdir -p "${OPENSSL_LIB_DIR}" || die
	local lib
	for lib in crypto ssl; do
		ln -s "${ESYSROOT}/usr/$(get_libdir)/lib${lib}.so.3" "${OPENSSL_LIB_DIR}/lib${lib}.so" || die
	done
	cargo_src_configure
}

src_compile() {
	cargo_src_compile -p query-engine-node-api -p schema-engine-cli
}

src_install() {
	dobin "$(cargo_target_dir)/schema-engine"
	insinto "/usr/$(get_libdir)/${PN}"
	newins "$(cargo_target_dir)/libquery_engine.so" libquery_engine.so.node
}
