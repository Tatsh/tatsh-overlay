# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	actix-codec@0.5.2
	actix-files@0.6.10
	actix-http@3.12.1
	actix-macros@0.2.4
	actix-router@0.5.4
	actix-rt@2.11.0
	actix-server@2.6.0
	actix-service@2.0.3
	actix-tls@3.5.0
	actix-utils@3.0.1
	actix-web-codegen@4.3.0
	actix-web-httpauth@0.8.2
	actix-web@4.13.0
	actix@0.13.5
	actix_derive@0.6.2
	adler2@2.0.1
	aho-corasick@1.1.4
	aliasable@0.1.3
	alloc-no-stdlib@2.0.4
	alloc-stdlib@0.2.2
	allocator-api2@0.2.21
	android_system_properties@0.1.5
	anstream@1.0.0
	anstyle-parse@1.0.0
	anstyle-query@1.1.5
	anstyle-wincon@3.0.11
	anstyle@1.0.14
	anyhow@1.0.102
	arcstr@1.2.0
	arrayref@0.3.9
	arrayvec@0.7.6
	ascii@1.1.0
	asn1-rs-derive@0.6.0
	asn1-rs-impl@0.2.0
	asn1-rs@0.7.1
	assert_cmd@2.2.1
	async-stream-impl@0.3.6
	async-stream@0.3.6
	async-trait@0.1.89
	atoi@2.0.0
	atomic-waker@1.1.2
	atomic@0.6.1
	auto_enums@0.8.8
	autocfg@1.5.0
	aws-lc-rs@1.18.2
	aws-lc-sys@0.46.0
	base64@0.13.1
	base64@0.21.7
	base64@0.22.1
	base64@0.23.1
	base64ct@1.8.3
	bincode@1.3.3
	bitflags@1.3.2
	bitflags@2.11.1
	blake2b_simd@1.0.4
	block-buffer@0.10.4
	block-buffer@0.12.0
	block-buffer@0.9.0
	boolinator@2.4.0
	brotli-decompressor@5.0.0
	brotli@8.0.2
	bstr@1.12.1
	buf_redux@0.8.4
	bumpalo@3.20.2
	bytemuck@1.25.0
	byteorder-lite@0.1.0
	byteorder@1.5.0
	bytes@1.11.1
	bytestring@1.5.1
	castaway@0.2.4
	cc@1.2.61
	cfg-if@1.0.4
	cfg_aliases@0.2.1
	chacha20@0.10.0
	chrono@0.4.44
	chunked_transfer@1.5.0
	clap@4.6.1
	clap_builder@4.6.0
	clap_derive@4.6.1
	clap_lex@1.1.0
	cmake@0.1.58
	colorchoice@1.0.5
	combine@4.6.7
	compact_str@0.9.0
	concurrent-queue@2.5.0
	console_error_panic_hook@0.1.7
	const-oid@0.10.2
	const-oid@0.9.6
	constant_time_eq@0.3.1
	constant_time_eq@0.4.2
	convert_case@0.10.0
	cookie@0.16.2
	core-foundation-sys@0.8.7
	core-foundation@0.10.1
	cpufeatures@0.2.17
	cpufeatures@0.3.0
	crc-catalog@2.5.0
	crc32fast@1.5.0
	crc@3.4.0
	cron@0.16.0
	crossbeam-channel@0.5.15
	crossbeam-deque@0.8.6
	crossbeam-epoch@0.9.18
	crossbeam-queue@0.3.12
	crossbeam-utils@0.8.21
	crossterm@0.29.0
	crossterm_winapi@0.9.1
	crypto-common@0.1.7
	crypto-common@0.2.1
	crypto-mac@0.11.0
	ct-codecs@1.1.6
	curve25519-dalek@3.2.0
	darling@0.20.11
	darling_core@0.20.11
	darling_macro@0.20.11
	dashmap@5.5.3
	data-encoding@2.11.0
	der-parser@10.0.0
	der@0.7.10
	der@0.8.0
	deranged@0.5.8
	derive_builder@0.20.2
	derive_builder_core@0.20.2
	derive_builder_macro@0.20.2
	derive_more-impl@2.1.1
	derive_more@2.1.1
	derive_utils@0.15.1
	diff@0.1.13
	difflib@0.4.0
	digest@0.10.7
	digest@0.11.2
	digest@0.9.0
	displaydoc@0.1.7
	displaydoc@0.2.5
	document-features@0.2.12
	dotenvy@0.15.7
	downcast@0.11.0
	dunce@1.0.5
	either@1.15.0
	email-encoding@0.4.1
	email_address@0.2.9
	encoding_rs@0.8.35
	env_filter@1.0.1
	env_logger@0.11.10
	equivalent@1.0.2
	errno@0.3.14
	etcetera@0.8.0
	event-listener@5.4.1
	fallible-iterator@0.3.0
	fastrand@2.4.1
	fiat-crypto@0.3.0
	figment@0.10.19
	figment_file_provider_adapter@0.1.1
	filetime@0.2.27
	find-msvc-tools@0.1.9
	flate2@1.1.9
	float-cmp@0.10.0
	flume@0.11.1
	fnv@1.0.7
	foldhash@0.1.5
	foldhash@0.2.0
	foreign-types-shared@0.1.1
	foreign-types@0.3.2
	form_urlencoded@1.2.2
	fragile@2.1.0
	fs_extra@1.3.0
	fslock@0.2.1
	futures-channel@0.3.32
	futures-core@0.3.32
	futures-executor@0.3.32
	futures-intrusive@0.5.0
	futures-io@0.3.32
	futures-macro@0.3.32
	futures-sink@0.3.32
	futures-task@0.3.32
	futures-timer@3.0.3
	futures-util@0.3.32
	futures@0.3.32
	generic-array@0.14.7
	generic-bytes@0.1.0
	getrandom@0.1.16
	getrandom@0.2.17
	getrandom@0.3.4
	getrandom@0.4.2
	gimli@0.32.3
	glob@0.3.3
	gloo-console@0.2.3
	gloo-console@0.4.0
	gloo-dialogs@0.1.1
	gloo-events@0.1.2
	gloo-events@0.3.0
	gloo-file@0.2.3
	gloo-file@0.4.0
	gloo-net@0.7.0
	gloo-render@0.1.1
	gloo-storage@0.2.2
	gloo-timers@0.2.6
	gloo-utils@0.1.7
	gloo-utils@0.3.0
	gloo@0.4.2
	graphql-introspection-query@0.2.0
	graphql-parser@0.4.1
	graphql_client@0.11.0
	graphql_client_codegen@0.11.0
	graphql_query_derive@0.11.0
	h2@0.3.27
	hashbrown@0.14.5
	hashbrown@0.15.5
	hashbrown@0.16.1
	hashbrown@0.17.0
	hashbrown@0.9.1
	hashlink@0.10.0
	heck@0.4.1
	heck@0.5.0
	hermit-abi@0.5.2
	hex@0.4.3
	hkdf@0.11.0
	hkdf@0.12.4
	hmac@0.11.0
	hmac@0.12.1
	home@0.5.12
	http-body-util@0.1.5
	http-body@1.1.0
	http-range@0.1.5
	http@0.2.12
	http@1.4.0
	httparse@1.10.1
	httpdate@1.0.3
	hybrid-array@0.4.11
	hyper-rustls@0.27.10
	hyper-util@0.1.21
	hyper@1.12.0
	iana-time-zone-haiku@0.1.2
	iana-time-zone@0.1.65
	icu_collections@2.2.0
	icu_locale_core@2.2.0
	icu_normalizer@2.2.0
	icu_normalizer_data@2.2.0
	icu_properties@2.2.0
	icu_properties_data@2.2.0
	icu_provider@2.2.0
	id-arena@2.3.0
	ident_case@1.0.1
	idna@0.2.3
	idna@1.1.0
	idna_adapter@1.2.2
	if_chain@1.0.3
	image@0.25.10
	impl-more@0.1.9
	indexmap@1.6.2
	indexmap@2.14.0
	inherent@1.0.13
	inlinable_string@0.1.15
	ipnet@2.12.0
	is_terminal_polyfill@1.70.2
	itertools@0.14.0
	itoa@1.0.18
	jiff-static@0.2.24
	jiff@0.2.24
	jobserver@0.1.34
	js-sys@0.3.97
	juniper@0.17.1
	juniper_codegen@0.17.0
	jwt@0.16.0
	language-tags@0.3.2
	lazy_static@1.5.0
	lber@0.4.2
	lber@0.5.1
	ldap3@0.12.1
	ldap3_proto@0.7.1
	leb128@0.2.6
	leb128fmt@0.1.0
	lettre@0.11.21
	libc@0.2.186
	libm@0.2.16
	libredox@0.1.16
	libsqlite3-sys@0.30.1
	linux-raw-sys@0.12.1
	litemap@0.8.2
	litrs@1.0.0
	local-channel@0.1.5
	local-waker@0.1.4
	lock_api@0.4.14
	log@0.4.29
	lru-slab@0.1.3
	matchers@0.2.0
	matches@0.1.10
	md-5@0.10.6
	memchr@2.8.0
	mime@0.3.17
	mime_guess@2.0.5
	minimal-lexical@0.2.1
	miniz_oxide@0.8.9
	mio@1.2.0
	mockall@0.14.0
	mockall_derive@0.14.0
	moxcms@0.8.1
	multipart@0.18.0
	mutually_exclusive_features@0.1.0
	native-tls@0.2.18
	nix@0.31.2
	nom@7.1.3
	nom@8.0.0
	normalize-line-endings@0.3.0
	nu-ansi-term@0.50.3
	num-bigint-dig@0.8.6
	num-bigint@0.4.6
	num-conv@0.2.1
	num-integer@0.1.46
	num-iter@0.1.45
	num-traits@0.2.19
	num_cpus@1.17.0
	num_threads@0.1.7
	oid-registry@0.8.1
	once_cell@1.21.4
	once_cell_polyfill@1.70.2
	opaque-debug@0.3.1
	opaque-ke@0.7.0
	openssl-macros@0.1.1
	openssl-probe@0.2.1
	openssl-src@300.6.0+3.6.2
	openssl-sys@0.9.114
	openssl@0.10.78
	ordered-float@4.6.0
	orion@0.17.14
	ouroboros@0.18.5
	ouroboros_macro@0.18.5
	parking@2.2.1
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	pear@0.2.9
	pear_codegen@0.2.9
	peg-macros@0.8.5
	peg-runtime@0.8.5
	peg@0.8.5
	pem-rfc7468@0.7.0
	pem-rfc7468@1.0.0
	percent-encoding@2.3.2
	phf@0.11.3
	phf_generator@0.11.3
	phf_macros@0.11.3
	phf_shared@0.11.3
	pin-project-internal@1.1.11
	pin-project-lite@0.2.17
	pin-project@1.1.11
	pkcs1@0.7.5
	pkcs8@0.10.2
	pkg-config@0.3.33
	plain@0.2.3
	portable-atomic-util@0.2.7
	portable-atomic@1.13.1
	potential_utf@0.1.5
	powerfmt@0.2.0
	ppv-lite86@0.2.21
	predicates-core@1.0.10
	predicates-tree@1.0.13
	predicates@3.1.4
	pretty_assertions@1.4.1
	prettyplease@0.2.37
	proc-macro-crate@3.5.0
	proc-macro-error-attr2@2.0.0
	proc-macro-error-attr@1.0.4
	proc-macro-error2@2.0.1
	proc-macro-error@1.0.4
	proc-macro2-diagnostics@0.10.1
	proc-macro2@1.0.106
	pxfm@0.1.29
	quick-error@1.2.3
	quinn-proto@0.11.19
	quinn-udp@0.5.16
	quinn@0.11.12
	quote@1.0.45
	quoted_printable@0.5.2
	r-efi@5.3.0
	r-efi@6.0.0
	rand@0.10.1
	rand@0.8.6
	rand_chacha@0.3.1
	rand_core@0.10.1
	rand_core@0.5.1
	rand_core@0.6.4
	rand_pcg@0.10.2
	rayon-core@1.13.0
	rayon@1.12.0
	redox_syscall@0.5.18
	redox_syscall@0.7.4
	ref-cast-impl@1.0.25
	ref-cast@1.0.25
	regex-automata@0.4.14
	regex-lite@0.1.9
	regex-syntax@0.8.10
	regex@1.12.3
	relative-path@1.9.3
	requestty-ui@0.6.3
	requestty@0.6.3
	reqwest@0.12.28
	ring@0.17.14
	rouille@3.6.2
	route-recognizer@0.3.1
	rsa@0.9.10
	rstest@0.26.1
	rstest_macros@0.26.1
	rust-argon2@2.1.0
	rustc-demangle@0.1.27
	rustc-hash@2.1.3
	rustc_version@0.4.1
	rusticata-macros@4.1.0
	rustix@1.1.4
	rustls-native-certs@0.8.3
	rustls-pemfile@2.2.0
	rustls-pki-types@1.14.1
	rustls-webpki@0.103.13
	rustls-webpki@0.103.16
	rustls@0.23.39
	rustls@0.23.46
	rustversion@1.0.22
	ryu@1.0.23
	safemem@0.3.3
	schannel@0.1.29
	scoped-tls-hkt@0.1.5
	scopeguard@1.2.0
	sea-bae@0.2.1
	sea-orm-macros@1.1.20
	sea-orm@1.1.20
	sea-query-binder@0.7.0
	sea-query@0.32.7
	secstr@0.5.1
	security-framework-sys@2.17.0
	security-framework@3.7.0
	semver@1.0.28
	serde-wasm-bindgen@0.3.1
	serde@1.0.228
	serde_bytes@0.11.19
	serde_core@1.0.228
	serde_derive@1.0.228
	serde_json@1.0.149
	serde_spanned@0.6.9
	serde_urlencoded@0.7.1
	serial_test@2.0.0
	serial_test_derive@2.0.0
	sha1@0.10.6
	sha1@0.11.0
	sha1_smol@1.0.1
	sha2@0.10.9
	sha2@0.9.9
	sharded-slab@0.1.7
	shell-words@1.1.1
	shlex@1.3.0
	signal-hook-mio@0.2.5
	signal-hook-registry@1.4.8
	signal-hook@0.3.18
	signature@2.2.0
	simd-adler32@0.3.9
	siphasher@1.0.2
	slab@0.4.12
	smallvec@1.15.1
	smawk@0.3.2
	socket2@0.5.10
	socket2@0.6.3
	spin@0.9.8
	spki@0.7.3
	sqlx-core@0.8.6
	sqlx-macros-core@0.8.6
	sqlx-macros@0.8.6
	sqlx-mysql@0.8.6
	sqlx-postgres@0.8.6
	sqlx-sqlite@0.8.6
	sqlx@0.8.6
	stable_deref_trait@1.2.1
	static_assertions@1.1.0
	stringprep@0.1.5
	strsim@0.11.1
	strum@0.26.3
	strum@0.28.0
	strum_macros@0.28.0
	subtle@2.6.1
	syn@1.0.109
	syn@2.0.117
	sync_wrapper@1.0.2
	synstructure@0.13.2
	tempfile@3.27.0
	termcolor@1.4.1
	termtree@0.5.1
	textwrap@0.15.2
	thiserror-impl@1.0.69
	thiserror-impl@2.0.18
	thiserror@1.0.69
	thiserror@2.0.18
	thread_local@1.1.9
	threadpool@1.8.1
	time-core@0.1.8
	time-macros@0.2.27
	time@0.3.47
	tiny_http@0.12.0
	tinystr@0.8.3
	tinyvec@1.11.0
	tinyvec_macros@0.1.1
	tokio-macros@2.7.0
	tokio-rustls@0.26.4
	tokio-stream@0.1.18
	tokio-util@0.7.18
	tokio@1.52.1
	toml@0.8.23
	toml_datetime@0.6.11
	toml_datetime@1.1.1+spec-1.1.0
	toml_edit@0.22.27
	toml_edit@0.25.11+spec-1.1.0
	toml_parser@1.1.2+spec-1.1.0
	toml_write@0.1.2
	tower-http@0.6.11
	tower-layer@0.3.3
	tower-service@0.3.3
	tower@0.5.3
	tracing-actix-web@0.7.21
	tracing-attributes@0.1.31
	tracing-core@0.1.36
	tracing-forest@0.3.1
	tracing-log@0.2.0
	tracing-subscriber@0.3.23
	tracing@0.1.44
	try-lock@0.2.5
	twoway@0.1.8
	typenum@1.20.0
	uncased@0.9.10
	unicase@2.9.0
	unicode-bidi@0.3.18
	unicode-ident@1.0.24
	unicode-linebreak@0.1.5
	unicode-normalization@0.1.25
	unicode-properties@0.1.4
	unicode-segmentation@1.13.2
	unicode-width@0.1.14
	unicode-xid@0.2.6
	untrusted@0.9.0
	ureq-proto@0.6.0
	ureq@3.3.0
	url-escape@0.1.1
	url@2.5.8
	urlencoding@2.1.3
	utf8-zero@0.8.1
	utf8_iter@1.0.4
	utf8parse@0.2.2
	uuid@1.23.1
	v_htmlescape@0.15.8
	validator@0.14.0
	validator_derive@0.14.0
	validator_types@0.14.0
	valuable@0.1.1
	vcpkg@0.2.15
	version_check@0.9.5
	void@1.0.2
	wait-timeout@0.2.1
	walrus-macro@0.26.0
	walrus@0.26.1
	want@0.3.2
	wasi@0.11.1+wasi-snapshot-preview1
	wasi@0.9.0+wasi-snapshot-preview1
	wasip2@1.0.3+wasi-0.2.9
	wasip3@0.4.0+wasi-0.3.0-rc-2026-01-06
	wasite@0.1.0
	wasm-bindgen-cli-support@0.2.120
	wasm-bindgen-cli@0.2.120
	wasm-bindgen-futures@0.4.70
	wasm-bindgen-macro-support@0.2.120
	wasm-bindgen-macro@0.2.120
	wasm-bindgen-shared@0.2.120
	wasm-bindgen-test-shared@0.2.120
	wasm-bindgen@0.2.120
	wasm-encoder@0.244.0
	wasm-encoder@0.245.1
	wasm-metadata@0.244.0
	wasmparser@0.244.0
	wasmparser@0.245.1
	wasmprinter@0.245.1
	web-sys@0.3.97
	web-time@1.1.0
	webpki-root-certs@1.0.7
	webpki-roots@0.26.11
	webpki-roots@1.0.11
	webpki-roots@1.0.7
	whoami@1.6.1
	winapi-i686-pc-windows-gnu@0.4.0
	winapi-util@0.1.11
	winapi-x86_64-pc-windows-gnu@0.4.0
	winapi@0.3.9
	windows-core@0.62.2
	windows-implement@0.60.2
	windows-interface@0.59.3
	windows-link@0.2.1
	windows-result@0.4.1
	windows-strings@0.5.1
	windows-sys@0.48.0
	windows-sys@0.52.0
	windows-sys@0.61.2
	windows-targets@0.48.5
	windows-targets@0.52.6
	windows_aarch64_gnullvm@0.48.5
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_msvc@0.48.5
	windows_aarch64_msvc@0.52.6
	windows_i686_gnu@0.48.5
	windows_i686_gnu@0.52.6
	windows_i686_gnullvm@0.52.6
	windows_i686_msvc@0.48.5
	windows_i686_msvc@0.52.6
	windows_x86_64_gnu@0.48.5
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnullvm@0.48.5
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_msvc@0.48.5
	windows_x86_64_msvc@0.52.6
	winnow@0.7.15
	winnow@1.0.2
	winsplit@0.1.0
	wit-bindgen-core@0.51.0
	wit-bindgen-rust-macro@0.51.0
	wit-bindgen-rust@0.51.0
	wit-bindgen@0.51.0
	wit-bindgen@0.57.1
	wit-component@0.244.0
	wit-parser@0.244.0
	writeable@0.6.3
	x509-parser@0.18.1
	yansi@1.0.1
	yew-macro@0.19.3
	yew-router-macro@0.16.0
	yew-router@0.16.0
	yew@0.19.3
	yoke-derive@0.8.2
	yoke@0.8.2
	zerocopy-derive@0.8.48
	zerocopy@0.8.48
	zerofrom-derive@0.1.7
	zerofrom@0.1.7
	zeroize@1.8.2
	zeroize_derive@1.4.3
	zerotrie@0.2.4
	zerovec-derive@0.11.3
	zerovec@0.11.6
	zmij@1.0.21
	zstd-safe@7.2.4
	zstd-sys@2.0.16+zstd.1.5.7
	zstd@0.13.3
	zune-core@0.5.1
	zune-jpeg@0.5.15
"

declare -A GIT_CRATES=(
	[yew_form]='https://github.com/jfbilodeau/yew_form;4b9fabffb63393ec7626a4477fd36de12a07fac9;yew_form-%commit%/yew_form'
	[yew_form_derive]='https://github.com/jfbilodeau/yew_form;4b9fabffb63393ec7626a4477fd36de12a07fac9;yew_form-%commit%/yew_form_derive'
)

RUST_MIN_VER="1.91.0"
# The web interface is WebAssembly; dev-lang/rust-bin has no wasm32 sysroot.
RUST_REQ_USE="rust_sysroots_wasm(-)"

inherit cargo edo systemd tmpfiles

WASM_BINDGEN_PV="0.2.120"

DESCRIPTION="Light LDAP implementation for authentication"
HOMEPAGE="https://github.com/lldap/lldap"
# The web interface's stylesheets, scripts and fonts, fetched by upstream's
# Docker image from app/static/libraries.txt and app/static/fonts/fonts.txt.
SRC_URI="
	https://github.com/lldap/lldap/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://cdn.jsdelivr.net/npm/bootstrap-dark-5@1.1.3/dist/css/bootstrap-nightshade.min.css
		-> ${PN}-static-bootstrap-nightshade-1.1.3.min.css
	https://cdn.jsdelivr.net/npm/bootstrap-dark-5@1.1.3/dist/js/darkmode.min.js
		-> ${PN}-static-darkmode-1.1.3.min.js
	https://cdn.jsdelivr.net/npm/bootstrap@5.1.1/dist/js/bootstrap.bundle.min.js
		-> ${PN}-static-bootstrap.bundle-5.1.1.min.js
	https://cdn.jsdelivr.net/npm/bootstrap-icons@1.5.0/font/bootstrap-icons.css
		-> ${PN}-static-bootstrap-icons-1.5.0.css
	https://cdn.jsdelivr.net/npm/bootstrap-icons@1.5.0/font/fonts/bootstrap-icons.woff2
		-> ${PN}-static-bootstrap-icons-1.5.0.woff2
	https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css
		-> ${PN}-static-font-awesome-4.7.0.min.css
	https://fonts.gstatic.com/s/bebasneue/v2/JTUSjIg69CK48gW7PXoo9Wdhyzbi.woff2
		-> ${PN}-static-JTUSjIg69CK48gW7PXoo9Wdhyzbi.woff2
	https://fonts.gstatic.com/s/bebasneue/v2/JTUSjIg69CK48gW7PXoo9Wlhyw.woff2
		-> ${PN}-static-JTUSjIg69CK48gW7PXoo9Wlhyw.woff2
	${CARGO_CRATE_URIS}
"
S="${WORKDIR}/${PN}-${PV}"

# lldap is GPL-3; the bundled wasm-bindgen CLI and the web interface's
# Bootstrap, Bootstrap Icons, Font Awesome and Bebas Neue assets.
LICENSE="GPL-3 || ( Apache-2.0 MIT ) MIT OFL-1.1"
LICENSE+="
	0BSD Apache-2.0 BSD-2 BSD CDLA-Permissive-2.0 ISC MIT MPL-2.0
	Unicode-3.0 Unlicense ZLIB
"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	acct-group/lldap
	dev-db/sqlite:3
"
RDEPEND="
	${DEPEND}
	acct-user/lldap
"
BDEPEND="virtual/pkgconfig"

QA_FLAGS_IGNORED="usr/share/lldap/app/pkg/.*"

PATCHES=( "${FILESDIR}/${PN}-config-paths.patch" )

src_configure() {
	export LIBSQLITE3_SYS_USE_PKG_CONFIG=1
	cargo_src_configure
}

src_compile() {
	# wasm-bindgen's CLI must match the wasm-bindgen crate exactly. Not --locked:
	# Cargo records the eclass's unused yew_form [patch] entries in its lock.
	cargo_env cargo build --release --offline \
		--manifest-path "${ECARGO_VENDOR}/wasm-bindgen-cli-${WASM_BINDGEN_PV}/Cargo.toml" \
		--target-dir "${WORKDIR}/wasm-bindgen-target" --bin wasm-bindgen || die

	# The web interface (upstream's app/build.sh, without wasm-pack).
	cargo_env cargo build --release --offline -p lldap_app \
		--target wasm32-unknown-unknown || die
	edo "${WORKDIR}/wasm-bindgen-target/release/wasm-bindgen" --target web \
		--out-dir app/pkg --out-name lldap_app --no-typescript \
		target/wasm32-unknown-unknown/release/lldap_app.wasm
	gzip -9 -k app/pkg/lldap_app_bg.wasm || die

	cargo_src_compile -p lldap -p lldap_migration_tool -p lldap_set_password
}

src_install() {
	dobin "$(cargo_target_dir)"/{lldap,lldap_migration_tool,lldap_set_password}

	insinto /usr/share/lldap/app
	newins app/index_local.html index.html
	doins -r app/pkg app/static
	insinto /usr/share/lldap/app/static
	local f
	for f in bootstrap-nightshade-1.1.3.min.css darkmode-1.1.3.min.js \
		bootstrap.bundle-5.1.1.min.js bootstrap-icons-1.5.0.css font-awesome-4.7.0.min.css; do
		newins "${DISTDIR}/${PN}-static-${f}" "${f/-[0-9].[0-9].[0-9]/}"
	done
	insinto /usr/share/lldap/app/static/fonts
	newins "${DISTDIR}/${PN}-static-bootstrap-icons-1.5.0.woff2" bootstrap-icons.woff2
	for f in JTUSjIg69CK48gW7PXoo9Wdhyzbi.woff2 JTUSjIg69CK48gW7PXoo9Wlhyw.woff2; do
		newins "${DISTDIR}/${PN}-static-${f}" "${f}"
	done

	insinto /etc/lldap
	newins lldap_config.docker_template.toml lldap_config.toml
	# Holds the JWT secret and the admin password; read by the lldap user.
	fowners root:lldap /etc/lldap/lldap_config.toml
	fperms 0640 /etc/lldap/lldap_config.toml
	systemd_dounit "${FILESDIR}/${PN}.service"
	newtmpfiles "${FILESDIR}/${PN}.tmpfiles" "${PN}.conf"

	dodoc CHANGELOG.md README.md docs/*.md
}

pkg_postinst() {
	tmpfiles_process "${PN}.conf"
	elog "Set jwt_secret and ldap_user_pass in /etc/lldap/lldap_config.toml"
	elog "before starting lldap.service. The web interface listens on port 17170."
}
