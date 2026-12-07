# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_NAME="GhidraRPXLoader"

inherit ghidra-extension

DESCRIPTION="Ghidra loader for Nintendo Wii U RPX/RPL executables"
HOMEPAGE="https://github.com/Maschell/GhidraRPXLoader"
SRC_URI="https://github.com/Maschell/${GHIDRA_EXT_NAME}/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.gh.tar.gz"
S="${WORKDIR}/${GHIDRA_EXT_NAME}-${PV}"

LICENSE="GPL-3"
KEYWORDS="~amd64"
