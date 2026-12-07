# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_NAME="GhidRust"

inherit ghidra-extension

COMMIT="e24fdf08e0db8ecedb9427b94b8248f69b9d4a2c"

DESCRIPTION="Ghidra extension for Rust binaries: detection, FID databases and a Rust view"
HOMEPAGE="https://github.com/DMaroo/GhidRust"
SRC_URI="https://github.com/DMaroo/${GHIDRA_EXT_NAME}/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${GHIDRA_EXT_NAME}-${COMMIT}"

LICENSE="MIT"
KEYWORDS="~amd64"
