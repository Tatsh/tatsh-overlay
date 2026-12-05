# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

SHA="507be6bca8ce1fb977a061481f1d79e8c610e309"

DESCRIPTION="Decoder for SILK v3 audio (WeChat amr/aud, QQ slk and Skype files)"
HOMEPAGE="https://github.com/kn007/silk-v3-decoder"
SRC_URI="https://github.com/kn007/silk-v3-decoder/archive/${SHA}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${SHA}/silk"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

src_prepare() {
	default
	# Respect the user's optimisation flags.
	sed -e 's/ -enable-threads -O3//' -i Makefile || die
}

src_compile() {
	local mymakeargs=( CC="$(tc-getCC)" CXX="$(tc-getCXX)" AR="$(tc-getAR)" RANLIB="$(tc-getRANLIB)" )
	emake "${mymakeargs[@]}" lib
	# Link the objects rather than the static library, whose index ar cannot
	# write for LTO objects.
	emake "${mymakeargs[@]}" LIBS= LDLIBS="$(echo src/*.o)" decoder
}

src_install() {
	newbin decoder "${PN}"
	dodoc ../README.md
}
