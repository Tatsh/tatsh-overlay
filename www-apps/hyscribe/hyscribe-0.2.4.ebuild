# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	addr2line@0.26.1
	adler2@2.0.1
	allocator-api2@0.2.21
	anstyle@1.0.14
	anyhow@1.0.104
	arbitrary@1.5.0
	askama@0.16.1
	askama_derive@0.16.1
	askama_macros@0.16.1
	askama_parser@0.16.1
	async-trait@0.1.92
	atomic-waker@1.1.2
	autocfg@1.5.1
	axum-core@0.5.6
	axum@0.8.9
	base64@0.22.1
	base64@0.23.1
	bit-set@0.11.1
	bit-vec@0.10.1
	bitflags@2.13.2
	blake2@0.10.6
	block-buffer@0.10.4
	block-buffer@0.12.1
	blowfish@0.10.0
	borsh-derive@1.8.1
	borsh@1.8.1
	bumpalo@3.20.4
	byteorder-lite@0.1.0
	byteorder@1.5.0
	bytes@1.12.1
	cc@1.4.5
	cfg-if@1.0.5
	cfg_aliases@0.2.2
	chacha20@0.10.2
	cipher@0.5.2
	clap@4.6.7
	clap_builder@4.6.7
	clap_derive@4.6.7
	clap_lex@1.1.1
	cobs@0.3.0
	color_quant@1.1.0
	core_detect@1.0.0
	cpp_demangle@0.5.1
	cpufeatures@0.2.17
	cpufeatures@0.3.1
	cranelift-assembler-x64-meta@0.137.4
	cranelift-assembler-x64@0.137.4
	cranelift-bforest@0.137.4
	cranelift-bitset@0.137.4
	cranelift-codegen-meta@0.137.4
	cranelift-codegen-shared@0.137.4
	cranelift-codegen@0.137.4
	cranelift-control@0.137.4
	cranelift-entity@0.137.4
	cranelift-frontend@0.137.4
	cranelift-isle@0.137.4
	cranelift-native@0.137.4
	cranelift-srcgen@0.137.4
	crc-catalog@2.5.0
	crc32fast@1.4.2
	crc@3.4.0
	crossbeam-queue@0.3.14
	crossbeam-utils@0.8.23
	crypto-common@0.1.6
	crypto-common@0.2.2
	digest@0.10.7
	digest@0.11.3
	displaydoc@0.2.7
	dlmalloc@0.2.14
	dotenvy@0.15.7
	either@1.19.0
	email-encoding@0.4.3
	email_address@0.2.9
	embedded-io@0.4.0
	embedded-io@0.6.1
	encoding_rs@0.8.44
	equivalent@1.0.3
	errno@0.3.14
	event-listener@5.4.2
	fastrand@2.5.0
	fdeflate@0.3.7
	find-msvc-tools@0.1.15
	flate2@1.1.5
	fnv@1.0.7
	foldhash@0.2.0
	form_urlencoded@1.2.3
	futures-channel@0.3.34
	futures-core@0.3.34
	futures-intrusive@0.5.0
	futures-io@0.3.34
	futures-sink@0.3.34
	futures-task@0.3.34
	futures-util@0.3.34
	futures@0.3.34
	generic-array@0.14.9
	getrandom@0.2.17
	getrandom@0.4.3
	gif@0.14.2
	gimli@0.33.0
	hashbrown@0.16.1
	hashbrown@0.17.1
	hashlink@0.11.1
	heck@0.5.0
	hex@0.4.3
	http-body-util@0.1.5
	http-body@1.1.0
	http@1.5.0
	httparse@1.10.1
	httpdate@1.0.3
	hybrid-array@0.4.15
	hyper-util@0.1.21
	hyper@1.12.0
	icu_collections@2.4.0
	icu_locale_core@2.4.0
	icu_normalizer@2.4.0
	icu_normalizer_data@2.4.0
	icu_properties@2.4.0
	icu_properties_data@2.4.0
	icu_provider@2.4.0
	id-arena@2.3.0
	idna@1.1.0
	idna_adapter@1.2.2
	image-webp@0.2.4
	indexmap@2.14.2
	inout@0.2.5
	itertools@0.14.0
	itoa@1.0.18
	jiff-tzdb@0.1.9
	jpeg-encoder@0.7.1
	kamadak-exif@0.6.2
	leb128fmt@0.1.0
	lettre@0.11.24
	libc@0.2.191
	libm@0.2.16
	libmimalloc-sys@0.1.49
	linux-raw-sys@0.12.1
	litemap@0.8.3
	lock_api@0.4.14
	log@0.4.34
	mach2@0.6.0
	matchit@0.8.4
	memchr@2.8.3
	memfd@0.6.6
	mimalloc@0.1.52
	mime@0.3.17
	miniz_oxide@0.8.9
	mio@1.2.4
	multiversion_no_op@1.0.0
	mutate_once@0.1.2
	nom@8.0.0
	num-traits@0.2.19
	object@0.40.0
	once_cell@1.21.4
	openssl-probe@0.2.2
	parking@2.2.1
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	percent-encoding@2.3.2
	pin-project-lite@0.2.19
	png@0.18.1
	postcard@1.1.3
	potential_utf@0.1.6
	prettyplease@0.2.37
	proc-macro-crate@3.5.0
	proc-macro2@1.0.107
	proptest@1.12.0
	pulley-interpreter@50.0.4
	pulley-macros@50.0.4
	quick-error@1.2.3
	quick-error@2.0.1
	quote@1.0.47
	quoted_printable@0.5.2
	r-efi@6.0.0
	rand@0.10.3
	rand_core@0.10.1
	rand_xorshift@0.5.0
	redox_syscall@0.5.18
	regalloc2@0.15.2
	regex-syntax@0.8.11
	ring@0.17.14
	rustc-demangle@0.1.28
	rustc-hash@2.1.3
	rustix@1.1.6
	rustls-pki-types@1.16.0
	rustls-webpki@0.103.17
	rustls@0.23.46
	rustversion@1.0.23
	rusty-fork@0.3.1
	ryu@1.0.23
	scopeguard@1.2.0
	semver@1.0.28
	serde@1.0.229
	serde_core@1.0.229
	serde_derive@1.0.229
	serde_json@1.0.157
	serde_path_to_error@0.1.20
	serde_urlencoded@0.7.1
	sha1@0.11.0
	sha2@0.10.9
	sha2@0.11.1
	shlex@2.0.1
	signal-hook-registry@1.4.8
	signal-hook@0.4.5
	simd-adler32@0.3.7
	simdutf8@0.1.5
	slab@0.4.12
	smallvec@1.16.4
	socket2@0.6.5
	sqlparser@0.64.0
	sqlx-core@0.9.0
	sqlx-macros-core@0.9.0
	sqlx-macros@0.9.0
	sqlx-mysql@0.9.0
	sqlx@0.9.0
	stable_deref_trait@1.2.1
	subtle@2.6.1
	syn@2.0.119
	syn@3.0.9
	sync_wrapper@1.0.2
	synstructure@0.14.0
	target-lexicon@0.13.6
	tempfile@3.27.0
	termcolor@1.4.1
	thiserror-impl@2.0.21
	thiserror@2.0.21
	tinystr@0.8.5
	tokio-macros@2.7.2
	tokio-rustls@0.26.6
	tokio-stream@0.1.19
	tokio@1.54.1
	toml_datetime@1.1.2+spec-1.1.0
	toml_edit@0.25.17+spec-1.1.0
	toml_parser@1.1.5+spec-1.1.0
	tower-layer@0.3.3
	tower-service@0.3.3
	tower@0.5.3
	tracing-attributes@0.1.31
	tracing-core@0.1.36
	tracing@0.1.44
	try-lock@0.2.5
	typenum@1.20.1
	unarray@0.1.4
	unicode-ident@1.0.27
	unicode-xid@0.2.6
	untrusted@0.9.0
	url@2.5.9
	utf8_iter@1.0.4
	version_check@0.9.5
	wait-timeout@0.2.1
	want@0.3.2
	wasi@0.11.1+wasi-snapshot-preview1
	wasm-encoder@0.247.0
	wasm-encoder@0.261.0
	wasm-metadata@0.247.0
	wasm-metadata@0.261.0
	wasmparser@0.247.0
	wasmparser@0.261.0
	wasmprinter@0.261.0
	wasmtime-environ@50.0.4
	wasmtime-internal-component-macro@50.0.4
	wasmtime-internal-component-util@50.0.4
	wasmtime-internal-core@50.0.4
	wasmtime-internal-cranelift@50.0.4
	wasmtime-internal-fiber@50.0.4
	wasmtime-internal-jit-debug@50.0.4
	wasmtime-internal-jit-icache-coherence@50.0.4
	wasmtime-internal-unwinder@50.0.4
	wasmtime-internal-versioned-export-macros@50.0.4
	wasmtime-internal-wit-bindgen@50.0.4
	wasmtime@50.0.4
	webpki-roots@1.0.11
	weezl@0.1.12
	winapi-util@0.1.11
	windows-link@0.2.1
	windows-sys@0.52.0
	windows-sys@0.61.2
	windows-targets@0.52.6
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_msvc@0.52.6
	windows_i686_gnu@0.52.6
	windows_i686_gnullvm@0.52.6
	windows_i686_msvc@0.52.6
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_msvc@0.52.6
	winnow@1.0.4
	wit-bindgen-core@0.57.1
	wit-bindgen-rust-macro@0.57.1
	wit-bindgen-rust@0.57.1
	wit-bindgen@0.57.1
	wit-component@0.247.0
	wit-component@0.261.0
	wit-parser@0.247.0
	wit-parser@0.261.0
	writeable@0.6.4
	yoke-derive@0.8.4
	yoke@0.8.4
	zerofrom-derive@0.1.8
	zerofrom@0.1.8
	zeroize@1.9.1
	zerotrie@0.2.5
	zerovec-derive@0.11.7
	zerovec@0.11.9
	zmij@1.0.23
	zune-core@0.5.3
	zune-jpeg@0.5.15
"

RUST_MIN_VER="1.99.0"

inherit cargo systemd tmpfiles

DESCRIPTION="Drop-in replacement for WordPress written in Rust"
HOMEPAGE="https://github.com/hyscaler/HyScribe"
# The WordPress release whose wp-includes/wp-admin assets are embedded, and the
# themes it no longer bundles (themes/pinned.tsv). Upstream's build.rs checks
# their SHA-256 and would otherwise download them at build time.
WP_PV="7.1.5"
WP_THEMES=( twentytwentytwo.2.2 twentytwentyone.2.9 hello-elementor.3.5.2 )
SRC_URI="
	https://github.com/hyscaler/HyScribe/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://wordpress.org/wordpress-${WP_PV}.tar.gz
	https://downloads.wordpress.org/theme/twentytwentytwo.2.2.zip
	https://downloads.wordpress.org/theme/twentytwentyone.2.9.zip
	https://downloads.wordpress.org/theme/hello-elementor.3.5.2.zip
	${CARGO_CRATE_URIS}
"
S="${WORKDIR}/HyScribe-${PV}"

# Embedded WordPress assets and themes.
LICENSE="AGPL-3+ GPL-2+ GPL-3+"
# Dependent crate licenses
LICENSE+="
	0BSD Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD
	CDLA-Permissive-2.0 IJG ISC MIT Unicode-3.0 ZLIB
"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	acct-group/hyscribe
	acct-user/hyscribe
"
DEPEND="${RDEPEND}"
# Only for the theme zips in SRC_URI, which build.rs reads unextracted.
BDEPEND="app-arch/unzip"

# Lets the service keep its settings (.env) in /etc instead of in
# HYSCRIBE_HOME with the site's data.
PATCHES=( "${FILESDIR}/${PN}-env-file.patch" )

src_unpack() {
	# The WordPress tarball and theme zips are read by build.rs as they are.
	unpack "${P}.gh.tar.gz"
	cargo_crate_unpack
	cargo_gen_config

	mkdir "${WORKDIR}/theme-zips" || die
	local theme
	for theme in "${WP_THEMES[@]}"; do
		ln -s "${DISTDIR}/${theme}.zip" "${WORKDIR}/theme-zips/" || die
	done
}

src_configure() {
	# Exported here: cargo_src_install builds again.
	export HYSCRIBE_WORDPRESS_TARBALL="${DISTDIR}/wordpress-${WP_PV}.tar.gz"
	export HYSCRIBE_THEME_ZIPS="${WORKDIR}/theme-zips"
	cargo_src_configure
}

src_compile() {
	cargo_src_compile -p hyscribe
}

src_install() {
	cargo_src_install --path crates/hyscribe

	# Settings (database password, salts); the setup wizard writes them as the
	# hyscribe user.
	keepdir /etc/hyscribe
	fowners hyscribe:hyscribe /etc/hyscribe
	fperms 0700 /etc/hyscribe
	systemd_dounit "${FILESDIR}/${PN}.service"
	newtmpfiles "${FILESDIR}/${PN}.tmpfiles" "${PN}.conf"

	dodoc .env.example HISTORY.md NOTICE README.md packaging/README.txt
	dodoc -r docs
}

pkg_postinst() {
	tmpfiles_process "${PN}.conf"
	elog "Settings go in /etc/hyscribe/hyscribe.env (mode 0600, owned by hyscribe);"
	elog ".env.example in the documentation lists every key. Without it,"
	elog "hyscribe.service starts the setup wizard, which writes the file; its"
	elog "one-time secret is in /var/lib/hyscribe/logs/setup-secret."
}
