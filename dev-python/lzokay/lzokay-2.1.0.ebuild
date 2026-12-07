# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=maturin
PYTHON_COMPAT=( python3_{11..14} )

CRATES="
	autocfg-1.5.0
	heck-0.5.0
	indoc-2.0.6
	libc-0.2.177
	memoffset-0.9.1
	once_cell-1.21.3
	portable-atomic-1.11.1
	proc-macro2-1.0.101
	pyo3-0.26.0
	pyo3-build-config-0.26.0
	pyo3-ffi-0.26.0
	pyo3-macros-0.26.0
	pyo3-macros-backend-0.26.0
	quote-1.0.41
	syn-2.0.106
	target-lexicon-0.13.3
	unicode-ident-1.0.19
	unindent-0.2.4
	zerocopy-0.8.27
	zerocopy-derive-0.8.27
"

inherit cargo distutils-r1 pypi

DESCRIPTION="Python bindings for the lzokay LZO compression library"
HOMEPAGE="https://github.com/encounter/lzokay-rs https://pypi.org/project/lzokay/"
SRC_URI+=" ${CARGO_CRATE_URIS}"

LICENSE="MIT"
# Dependent crate licenses
LICENSE+=" Apache-2.0 BSD-2 MIT Unicode-DFS-2016"
SLOT="0"
KEYWORDS="~amd64"

src_unpack() {
	cargo_src_unpack
}
