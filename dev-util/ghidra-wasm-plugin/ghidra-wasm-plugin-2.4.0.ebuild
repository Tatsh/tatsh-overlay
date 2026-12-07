# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_NAME="ghidra-wasm-plugin"

inherit ghidra-extension

DESCRIPTION="Ghidra loader, processor module and analyzers for WebAssembly"
HOMEPAGE="https://github.com/nneonneo/ghidra-wasm-plugin"
SRC_URI="https://github.com/nneonneo/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="GPL-3"
KEYWORDS="~amd64"

PATCHES=( "${FILESDIR}/${PN}-ghidra-12.2.patch" )
