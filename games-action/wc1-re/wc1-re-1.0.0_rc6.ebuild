# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..15} )

inherit python-any-r1 toolchain-funcs

MY_PV="v${PV/_rc/-rc}"

DESCRIPTION="Wing Commander source reconstruction with an SDL2 port (game data required)"
HOMEPAGE="https://neuromancer.github.io/wc1-re/ https://github.com/neuromancer/wc1-re"
SRC_URI="https://github.com/neuromancer/wc1-re/archive/refs/tags/${MY_PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${MY_PV#v}"

# Bundled libmt32emu (Munt) is LGPL-2.1+, YMFM BSD, WCAT corrections MIT.
LICENSE="GPL-3 BSD LGPL-2.1+ MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-libs/lzo:2
	media-libs/libsdl2[opengl,sound,video]
"
RDEPEND="${DEPEND}"
BDEPEND="
	${PYTHON_DEPS}
	virtual/pkgconfig
"

PATCHES=( "${FILESDIR}/${PN}-ldflags.patch" )

src_compile() {
	# The SDL2 port without the Slint launcher (its CMake build fetches Slint
	# and its crates). MODERN_RELEASE drops the developer sanitizers.
	emake MODERN_RELEASE=1 \
		MODERN_CC="$(tc-getCC)" MODERN_CXX="$(tc-getCXX)" \
		MODERN_CFLAGS="${CFLAGS} -std=c11 -Wno-return-type -Wno-return-mismatch -Wno-error=incompatible-pointer-types" \
		MODERN_CXXFLAGS="${CXXFLAGS} -std=c++11" \
		modern
}

src_install() {
	# The game finds its SoundFont, translations and voices next to itself.
	local dir
	dir="/usr/$(get_libdir)/${PN}"
	exeinto "${dir}"
	doexe out-modern/wc1-modern
	insinto "${dir}"
	doins -r out-modern/swc-music.sf2 out-modern/translations out-modern/voices
	dosym -r "${dir}/wc1-modern" /usr/bin/wc1-modern
	dodoc README.md packaging/THIRD-PARTY-NOTICES.txt
}

pkg_postinst() {
	elog "No game data is included. Run wc1-modern from the directory that holds"
	elog "the GAMEDAT directory of Wing Commander (or Kilrathi Saga)."
}
