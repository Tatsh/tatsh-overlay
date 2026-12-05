# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools edo

SHA="2e27a1f545a582ecd7c1fad7900ddc46f8946c2a"

DESCRIPTION="PowerPC architecture emulator (runs Mac OS X and Linux for PowerPC)"
HOMEPAGE="https://github.com/sebastianbiallas/pearpc"
SRC_URI="https://github.com/sebastianbiallas/${PN}/archive/${SHA}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${SHA}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="media-libs/libsdl3"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_prepare() {
	default
	# Respect the user's optimisation flags.
	sed -e 's/ -O3"$/"/' -i configure.ac || die
	eautoreconf
}

src_configure() {
	local myeconfargs=(
		--disable-debug
		--disable-fpo
		--enable-cpu=jitc_x86_64
		--enable-ui=sdl
	)
	econf "${myeconfargs[@]}"
}

src_test() {
	# The x86-64 JIT does not implement AltiVec (upstream uses the generic
	# CPU for that).
	sed -e '\|test/test_altivec.cfg|d' -i test/run_tests.sh || die
	edo bash test/run_tests.sh ./src/ppc 60
}

src_install() {
	default
	dodoc ppccfg.example README.md
}
