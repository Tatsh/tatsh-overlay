# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="6502/65816 assembler and linker for NES development"
HOMEPAGE="https://github.com/bisqwit/nescom"
SRC_URI="https://github.com/bisqwit/nescom/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

PATCHES=(
	# Restore the allocator rebind the author commented out; modern libstdc++
	# rejects std::map with an allocator whose value_type differs.
	"${FILESDIR}"/nescom-libstdc++-allocator.patch
)

src_compile() {
	# Upstream bakes -Ofast into CXXFLAGS and ignores the environment; override
	# CXXFLAGS/LDFLAGS so user flags are respected. -std=c++17 is normally added
	# via `CXX +=`, which a command-line CXX assignment would drop, so pass it
	# here. CPP is used by depfun.mak to generate .depend.
	emake \
		CXX="$(tc-getCXX) -std=c++17" \
		CPP="$(tc-getCC)" \
		CXXFLAGS="${CXXFLAGS}" \
		LDFLAGS="${LDFLAGS} -pthread" \
		nescom neslink nescom-disasm
}

src_install() {
	dobin nescom neslink nescom-disasm
	einstalldocs
}
