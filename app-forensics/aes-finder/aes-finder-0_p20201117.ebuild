# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo toolchain-funcs

SHA="a7d6c2e328a6536b39fa0fd756770a84a06a1f77"

DESCRIPTION="Find AES keys in the memory of running processes"
HOMEPAGE="https://github.com/MantechUser/aes-finder"
SRC_URI="https://github.com/MantechUser/${PN}/archive/${SHA}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${SHA}"

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64"

src_compile() {
	# The Makefile builds with fixed debug flags.
	local f
	for f in aes-finder memdump; do
		# shellcheck disable=SC2086
		edo "$(tc-getCXX)" ${CXXFLAGS} ${LDFLAGS} -std=c++11 -o "${f}" "${f}.cpp" -lpthread
	done
}

src_install() {
	dobin aes-finder memdump
	dodoc README.md
}
