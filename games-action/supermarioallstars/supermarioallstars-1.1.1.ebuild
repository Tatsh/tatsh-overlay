# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake desktop flag-o-matic toolchain-funcs xdg

MY_PN="SuperMarioAllStars"

DESCRIPTION="Widescreen port of Super Mario All-Stars with co-op (needs the USA ROM)"
HOMEPAGE="https://github.com/Darhkfox/SuperMarioAllStars"
SRC_URI="https://github.com/Darhkfox/SuperMarioAllStars/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_PN}-${PV}"

# Luckiest Guy font Apache-2.0
LICENSE="MIT Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/freetype:2
	media-libs/libglvnd
	media-libs/libsdl2[opengl]
"
RDEPEND="
	${DEPEND}
	media-fonts/dejavu
	net-misc/curl
"
BDEPEND="dev-libs/stb"

src_prepare() {
	# Respect CFLAGS; system stb.
	sed -i -e 's/ -O2//' -e '/third_party\/stb/d' CMakeLists.txt || die
	rm -r third_party/stb || die
	cmake_src_prepare
}

src_configure() {
	append-cppflags "$($(tc-getPKG_CONFIG) --cflags stb)"
	cmake_src_configure
}

src_install() {
	# The title font is looked up next to the program; DejaVu comes from the
	# system.
	local dir
	dir="/usr/$(get_libdir)/${PN}"
	exeinto "${dir}"
	doexe "${BUILD_DIR}/${MY_PN}"
	insinto "${dir}"
	doins third_party/fonts/LuckiestGuy-Regular.ttf
	dosym -r "${dir}/${MY_PN}" "/usr/bin/${MY_PN}"

	domenu "packaging/linux/${PN}.desktop"
	doicon -s 192 "packaging/linux/${PN}.png"
	dodoc README.md
}

pkg_postinst() {
	xdg_pkg_postinst
	elog "The game needs your own Super Mario All-Stars (USA) ROM; it asks for it"
	elog "on first start. Saves go to ~/.local/share/SuperMarioAllStars."
}
