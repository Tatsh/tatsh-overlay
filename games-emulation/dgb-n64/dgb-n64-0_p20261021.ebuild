# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	aho-corasick@1.1.5
	anstream@1.0.0
	anstyle-parse@1.0.0
	anstyle-query@1.1.5
	anstyle-wincon@3.0.11
	anstyle@1.0.14
	autocfg@1.5.1
	bindgen@0.72.1
	bitflags@1.3.2
	bitflags@2.13.2
	byteorder@1.5.0
	capstone-sys@0.18.0
	capstone@0.14.0
	cc@1.9.0
	cexpr@0.6.0
	cfg-if@1.0.5
	clang-sys@1.9.1
	colorchoice@1.0.5
	darling@0.20.11
	darling_core@0.20.11
	darling_macro@0.20.11
	defmt-macros@1.2.0
	defmt-parser@1.1.0
	defmt@1.2.0
	derive_builder@0.20.2
	derive_builder_core@0.20.2
	derive_builder_macro@0.20.2
	dynasm@5.1.0
	dynasmrt@5.1.0
	either@1.19.0
	env_filter@2.0.0
	env_logger@0.11.11
	equivalent@1.0.3
	find-msvc-tools@0.1.15
	fixedbitset@0.5.7
	fnv@1.0.7
	foldhash@0.1.5
	glob@0.3.4
	hashbrown@0.15.5
	hashbrown@0.17.1
	ident_case@1.0.1
	indexmap@2.14.2
	is_terminal_polyfill@1.70.2
	itertools@0.13.0
	itertools@0.15.0
	jiff-core@0.1.1
	jiff-static@0.2.38
	jiff@0.2.38
	lazy_static@1.5.1
	libc@0.2.191
	libloading@0.8.9
	log@0.4.34
	memchr@2.8.3
	memmap2@0.9.11
	minimal-lexical@0.2.1
	nom-language@0.1.0
	nom@7.1.3
	nom@8.0.0
	num-traits@0.2.19
	once_cell_polyfill@1.70.2
	ordered-float@5.5.0
	petgraph@0.8.3
	portable-atomic-util@0.2.8
	portable-atomic@1.15.0
	prettyplease@0.2.37
	proc-bitfield-macros@0.5.3
	proc-bitfield@0.5.3
	proc-macro-error-attr3@3.1.1
	proc-macro-error3@3.1.1
	proc-macro2@1.0.107
	quote@1.0.47
	regex-automata@0.4.18
	regex-syntax@0.8.11
	regex@1.13.1
	rustc-hash@2.1.3
	serde@1.0.229
	serde_core@1.0.229
	serde_derive@1.0.229
	shlex@1.3.0
	shlex@2.0.1
	static_assertions@1.1.0
	strsim@0.11.1
	syn@2.0.119
	syn@3.0.9
	thiserror-impl@2.0.21
	thiserror@2.0.21
	unicode-ident@1.0.27
	utf8parse@0.2.2
	windows-link@0.2.1
	windows-sys@0.61.2
"

LLVM_COMPAT=( {21..23} )
RUST_MIN_VER="1.85.0"

inherit cargo cmake llvm-r2

COMMIT="cd84737b6a1b83e8fef1edc2bd3562954df44300"
DGBIR_COMMIT="0092cb761795f889d409a7b078e78132f965e35f"

DESCRIPTION="Nintendo 64 emulator with a Rust dynamic recompiler"
HOMEPAGE="https://github.com/Dillonb/n64"
SRC_URI="
	https://github.com/Dillonb/n64/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Dillonb/dgbir/archive/${DGBIR_COMMIT}.tar.gz
		-> dgbir-${DGBIR_COMMIT}.gh.tar.gz
	${CARGO_CRATE_URIS}
"
S="${WORKDIR}/n64-${COMMIT}"

# The emulator has no licence; dgbir (the JIT IR) is MIT.
LICENSE="all-rights-reserved MIT"
# Dependent crate licenses
LICENSE+=" Apache-2.0 BSD ISC MIT MPL-2.0 Unicode-3.0 ZLIB"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist mirror"

DEPEND="
	dev-libs/nativefiledialog-extended
	dev-qt/qtbase:6[gui,widgets]
	media-libs/libsamplerate
	media-libs/libsdl2[vulkan]
	media-libs/vulkan-loader
"
RDEPEND="${DEPEND}"
# shellcheck disable=SC2016
BDEPEND="
	dev-util/cbindgen
	$(llvm_gen_dep 'llvm-core/clang:${LLVM_SLOT}')
"

pkg_setup() {
	llvm-r2_pkg_setup
	rust_pkg_setup
}

src_unpack() {
	cargo_src_unpack
}

src_prepare() {
	rmdir src/jit/dgbir || die
	mv "${WORKDIR}/dgbir-${DGBIR_COMMIT}" src/jit/dgbir || die
	# No -Werror.
	sed -i -e 's/ -Werror=switch -Werror=format//' CMakeLists.txt || die
	cmake_src_prepare
}

src_configure() {
	# Corrosion runs Cargo; use the eclass's offline configuration.
	# shellcheck disable=SC2153
	export CARGO_HOME="${ECARGO_HOME}"
	local mycmakeargs=(
		# Not a git checkout: use the commit instead of "git rev-parse".
		# The emulator components are internal libraries.
		-DBUILD_SHARED_LIBS=OFF
		-DGIT_EXECUTABLE=OFF
		-DN64_GIT_COMMIT_HASH="${COMMIT}"
	)
	cmake_src_configure
}

src_compile() {
	cmake_src_compile
}

src_install() {
	cmake_src_install
	dodoc README.md
}
