# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

DESCRIPTION="Python client for Ghidra's Trace RMI debugger protocol"
HOMEPAGE="https://github.com/NationalSecurityAgency/ghidra"
# Built from the copy dev-util/ghidra installs: the protocol is versioned, so
# the client must match the installed Ghidra exactly.
S="${WORKDIR}/pypkg"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/protobuf-6.31.0[${PYTHON_USEDEP}]
	~dev-util/ghidra-${PV}
"
BDEPEND="~dev-util/ghidra-${PV}"

src_unpack() {
	cp -r "${BROOT}/opt/ghidra/Ghidra/Debug/Debugger-rmi-trace/pypkg" "${S}" || die
	# Prebuilt wheel.
	rm -r "${S}/dist" || die
}
