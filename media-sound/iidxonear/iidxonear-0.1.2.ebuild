# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	adler2@2.0.1
	aho-corasick@1.1.4
	anstream@1.0.0
	anstyle-parse@1.0.0
	anstyle-query@1.1.5
	anstyle-wincon@3.0.11
	anstyle@1.0.14
	anyhow@1.0.102
	base64@0.22.1
	bindgen@0.72.1
	bitflags@2.13.0
	byteorder@1.5.0
	cc@1.2.63
	cexpr@0.6.0
	cfg-if@1.0.4
	clang-sys@1.8.1
	clang@2.0.0
	clap@4.6.1
	clap_builder@4.6.0
	clap_derive@4.6.1
	clap_lex@1.1.0
	colorchoice@1.0.5
	crc32fast@1.5.0
	data-encoding@2.11.0
	displaydoc@0.2.6
	either@1.16.0
	ffmpeg-sys-the-third@5.0.0+ffmpeg-8.1
	ffmpeg-the-third@5.0.0+ffmpeg-8.1
	find-msvc-tools@0.1.9
	flate2@1.1.9
	form_urlencoded@1.2.2
	getrandom@0.2.17
	glob@0.3.3
	heck@0.5.0
	icu_collections@2.2.0
	icu_locale_core@2.2.0
	icu_normalizer@2.2.0
	icu_normalizer_data@2.2.0
	icu_properties@2.2.0
	icu_properties_data@2.2.0
	icu_provider@2.2.0
	idna@1.1.0
	idna_adapter@1.2.2
	is_terminal_polyfill@1.70.2
	itertools@0.13.0
	libc@0.2.186
	libloading@0.8.9
	libmimalloc-sys@0.1.49
	litemap@0.8.2
	lofty@0.24.0
	lofty_attr@0.12.0
	log@0.4.32
	memchr@2.8.2
	mimalloc@0.1.52
	minimal-lexical@0.2.1
	miniz_oxide@0.8.9
	nom@7.1.3
	ogg_pager@0.7.2
	once_cell@1.21.4
	once_cell_polyfill@1.70.2
	paste@1.0.15
	percent-encoding@2.3.2
	pkg-config@0.3.33
	potential_utf@0.1.5
	proc-macro2@1.0.106
	quote@1.0.45
	regex-automata@0.4.14
	regex-syntax@0.8.11
	regex@1.12.4
	ring@0.17.14
	rustc-hash@2.1.2
	rustls-pki-types@1.14.1
	rustls-webpki@0.103.13
	rustls@0.23.40
	serde@1.0.228
	serde_core@1.0.228
	serde_derive@1.0.228
	shlex@1.3.0
	shlex@2.0.1
	simd-adler32@0.3.9
	smallvec@1.15.1
	stable_deref_trait@1.2.1
	strsim@0.11.1
	subtle@2.6.1
	syn@2.0.117
	synstructure@0.13.2
	thiserror-impl@2.0.18
	thiserror@2.0.18
	tinystr@0.8.3
	unicode-ident@1.0.24
	untrusted@0.9.0
	ureq@2.12.1
	url@2.5.8
	utf8_iter@1.0.4
	utf8parse@0.2.2
	vcpkg@0.2.15
	wasi@0.11.1+wasi-snapshot-preview1
	webpki-roots@0.26.11
	webpki-roots@1.0.7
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
	writeable@0.6.3
	yoke-derive@0.8.2
	yoke@0.8.3
	zerofrom-derive@0.1.7
	zerofrom@0.1.8
	zeroize@1.8.2
	zerotrie@0.2.4
	zerovec-derive@0.11.3
	zerovec@0.11.6
"

LLVM_COMPAT=( {19..23} )

inherit cargo llvm-r2

# Sibling repository used as a path dependency (../iidxOnKnitting); no tags.
KNITTING_COMMIT="76db57ea1260bfc8f85c2e4d95b5e4780c0f29a3"

DESCRIPTION="Download and render beatmania IIDX songs to Ogg/Opus"
HOMEPAGE="https://github.com/Nyanm/iidxOnEar https://github.com/Nyanm/iidxOnKnitting"
SRC_URI="
	https://github.com/Nyanm/iidxOnEar/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Nyanm/iidxOnKnitting/archive/${KNITTING_COMMIT}.tar.gz
		-> iidxOnKnitting-${KNITTING_COMMIT}.gh.tar.gz
	${CARGO_CRATE_URIS}
"
S="${WORKDIR}/iidxOnEar-${PV}"

LICENSE="MIT"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 BSD CDLA-Permissive-2.0 ISC MIT Unicode-3.0 WTFPL-2
"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="media-video/ffmpeg:=[opus]"
RDEPEND="${DEPEND}"
# ffmpeg-sys-the-third generates its bindings with bindgen (libclang).
# shellcheck disable=SC2016
BDEPEND="
	virtual/pkgconfig
	$(llvm_gen_dep 'llvm-core/clang:${LLVM_SLOT}')
"

pkg_setup() {
	llvm-r2_pkg_setup
	rust_pkg_setup
}

src_unpack() {
	cargo_src_unpack
	mv "${WORKDIR}/iidxOnKnitting-${KNITTING_COMMIT}" "${WORKDIR}/iidxOnKnitting" || die
}

src_prepare() {
	default
	# Link the system FFmpeg instead of the vendored Windows-only static libav.
	pushd "${WORKDIR}/iidxOnKnitting" >/dev/null || die
	eapply "${FILESDIR}/iidxOnKnitting-system-ffmpeg.patch"
	rm -r vendor || die
	popd >/dev/null || die
	# Only points FFMPEG_DIR at that vendored libav.
	rm .cargo/config.toml || die
	# ffmpeg-the-third 5 (from the patch) is the first release that builds
	# against FFmpeg 8.1.
	cp "${FILESDIR}/${P}-Cargo.lock" Cargo.lock || die
}

src_install() {
	cargo_src_install
	einstalldocs
}
