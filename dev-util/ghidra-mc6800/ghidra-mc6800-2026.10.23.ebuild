# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_NAME="GhidraMC6800"
GHIDRA_EXT_TESTS=junit5

inherit ghidra-extension

MY_PV="${PV//./_}"

DESCRIPTION="Ghidra processor modules for the Motorola 6800, 6801/6803 and 68HC11"
HOMEPAGE="https://github.com/sigurasg/GhidraMC6800"
SRC_URI="https://github.com/sigurasg/${GHIDRA_EXT_NAME}/archive/refs/tags/${MY_PV}.tar.gz
	-> ${P}.gh.tar.gz"
S="${WORKDIR}/${GHIDRA_EXT_NAME}-${MY_PV}"

LICENSE="Apache-2.0"
KEYWORDS="~amd64"
