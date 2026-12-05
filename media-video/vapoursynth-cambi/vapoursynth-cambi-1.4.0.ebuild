# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	aho-corasick@1.1.5
	alloca@0.4.0
	anes@0.1.6
	anstyle@1.0.14
	approx@0.5.1
	autocfg@1.5.1
	bon-macros@3.10.0
	bon@3.10.0
	bumpalo@3.20.3
	cast@0.3.0
	cc@1.4.4
	cfg-if@1.0.4
	ciborium-io@0.2.2
	ciborium-ll@0.2.2
	ciborium@0.2.2
	clap@4.6.6
	clap_builder@4.6.6
	clap_lex@1.1.0
	const-str@1.1.0
	criterion-plot@0.8.2
	criterion@0.8.2
	crossbeam-deque@0.8.7
	crossbeam-epoch@0.9.20
	crossbeam-utils@0.8.22
	crunchy@0.2.4
	darling@0.24.1
	darling_core@0.24.1
	darling_macro@0.24.1
	either@1.18.0
	find-msvc-tools@0.1.11
	futures-core@0.3.34
	futures-task@0.3.34
	futures-util@0.3.34
	glam@0.23.0
	half@2.7.1
	heck@0.5.0
	ident_case@1.0.1
	itertools@0.13.0
	itoa@1.0.18
	js-sys@0.3.104
	kolor-64@0.1.9
	libc@0.2.189
	memchr@2.8.3
	miette-derive@7.6.0
	miette@7.6.0
	num-derive@0.4.2
	num-derive@0.5.1
	num-traits@0.2.19
	once_cell@1.21.4
	oorandom@11.1.5
	page_size@0.6.0
	pin-project-lite@0.2.17
	plotters-backend@0.3.7
	plotters-svg@0.3.7
	plotters@0.3.7
	prettyplease@0.3.0
	proc-macro2@1.0.107
	quote@1.0.47
	rayon-core@1.13.0
	rayon@1.12.0
	regex-automata@0.4.18
	regex-syntax@0.8.11
	regex@1.13.1
	rustversion@1.0.23
	same-file@1.0.6
	seq-macro@0.3.6
	serde@1.0.229
	serde_core@1.0.229
	serde_derive@1.0.229
	serde_json@1.0.151
	shlex@2.0.1
	slab@0.4.12
	strsim@0.11.1
	strum@0.28.0
	strum_macros@0.28.0
	syn@2.0.119
	syn@3.0.4
	thiserror-impl@2.0.20
	thiserror@2.0.20
	tinytemplate@1.2.1
	unicode-ident@1.0.24
	unicode-width@0.1.14
	vapours@0.2.5
	walkdir@2.5.0
	wasm-bindgen-macro-support@0.2.127
	wasm-bindgen-macro@0.2.127
	wasm-bindgen-shared@0.2.127
	wasm-bindgen@0.2.127
	web-sys@0.3.104
	winapi-i686-pc-windows-gnu@0.4.0
	winapi-util@0.1.11
	winapi-x86_64-pc-windows-gnu@0.4.0
	winapi@0.3.9
	windows-link@0.2.1
	windows-sys@0.61.2
	zerocopy-derive@0.8.56
	zerocopy@0.8.56
	zmij@1.0.23
"

declare -A GIT_CRATES=(
	[vapoursynth4-rs]='https://github.com/inflation/vapoursynth4-rs;3764fcf38a505b704c0982c23c92aa38d245370d;vapoursynth4-rs-%commit%/vapoursynth4-rs'
	[vapoursynth4-sys]='https://github.com/inflation/vapoursynth4-rs;3764fcf38a505b704c0982c23c92aa38d245370d;vapoursynth4-rs-%commit%/vapoursynth4-sys'
)

inherit cargo

DESCRIPTION="VapourSynth plugin computing CAMBI, a banding metric"
HOMEPAGE="https://github.com/sgt0/vapoursynth-cambi"
SRC_URI="https://github.com/sgt0/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${CARGO_CRATE_URIS}"

LICENSE="MIT"
# Dependent crate licenses
LICENSE+=" Apache-2.0 MIT MPL-2.0 Unicode-3.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="media-video/vapoursynth"

QA_FLAGS_IGNORED="usr/lib.*/vapoursynth/libcambi.so"

src_prepare() {
	default
	# Cargo cannot patch the git source that [patch.crates-io] points at, so
	# point it at the unpacked GIT_CRATES checkout, a path dependency.
	local vs4="${WORKDIR}/vapoursynth4-rs-${GIT_CRATES[vapoursynth4-rs]#*;}"
	vs4="${vs4%%;*}"
	sed -e "s|^vapoursynth4-rs = { git = .*|vapoursynth4-rs = { path = \"${vs4}/vapoursynth4-rs\" }|" \
		-i Cargo.toml || die
	sed -e '\|^source = "git+https://github.com/inflation/vapoursynth4-rs|d' -i Cargo.lock || die
	# Respect the user's optimisation and LTO settings.
	sed -e '/^\[profile.release\]/,/^$/{/^\(codegen-units\|lto\)/d}' -i Cargo.toml || die
}

src_install() {
	exeinto "/usr/$(get_libdir)/vapoursynth"
	doexe "$(cargo_target_dir)/libcambi.so"
	dodoc README.md
}
