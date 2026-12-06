# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="NES 6502 assembler, linker and disassembler"
HOMEPAGE="https://github.com/bisqwit/nescom"
SRC_URI="https://github.com/bisqwit/nescom/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

PATCHES=( "${FILESDIR}/${PN}-cxx17-allocator-rebind.patch" )

src_compile() {
	# Plain Makefile; override the hardcoded g++/-Ofast so user CXX/flags win.
	# -std=c++17 must stay in CXX because the Makefile appends it with +=,
	# which is ignored once CXX is set on the command line.
	emake \
		CXX="$(tc-getCXX) -std=c++17" \
		CC="$(tc-getCC)" \
		CPP="$(tc-getCC)" \
		LD="$(tc-getCXX)" \
		OPTIM=
}

src_install() {
	dobin nescom neslink
	# Upstream builds generically named disassemblers; prefix them so they do
	# not grab namespace in /usr/bin.
	newbin disasm nescom-disasm
	newbin clever-disasm nescom-clever-disasm
	dodoc README.html
}
