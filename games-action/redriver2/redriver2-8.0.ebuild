# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop toolchain-funcs xdg

MY_PN="REDRIVER2"
PSYCROSS_COMMIT="e56e4cde1c2b8a15e0d4e38b26cdd9202e0d17e6"

DESCRIPTION="Reverse-engineered PC port of Driver 2 (PlayStation game data required)"
HOMEPAGE="https://github.com/OpenDriver2/REDRIVER2"
SRC_URI="
	https://github.com/OpenDriver2/REDRIVER2/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/OpenDriver2/PsyCross/archive/${PSYCROSS_COMMIT}.tar.gz
		-> psycross-${PSYCROSS_COMMIT}.tar.gz
"
S="${WORKDIR}/${MY_PN}-${PV}/src_rebuild"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libjpeg-turbo:=
	media-libs/libsdl2[opengl]
	media-libs/openal
	virtual/opengl
"
RDEPEND="${DEPEND}"
# The bundled premake "usage" module clashes with the built-in one of later
# premake 5 betas.
BDEPEND="~dev-util/premake-5.0.0_beta2"

src_prepare() {
	default
	rmdir PsyCross || die
	mv "${WORKDIR}/PsyCross-${PSYCROSS_COMMIT}" PsyCross || die
	# Respect CFLAGS.
	sed -i -e '/optimize "Speed"/d' premake5.lua || die
}

src_configure() {
	premake5 gmake2 || die
	# premake strips release builds itself.
	sed -i -e 's/ -s$//' build/*.make || die
}

src_compile() {
	emake -C build config=release_x64 CC="$(tc-getCC)" CXX="$(tc-getCXX)" \
		AR="$(tc-getAR)" verbose=1
}

src_install() {
	insinto /usr/share/redriver2
	doins -r ../data
	rm -r "${ED}"/usr/share/redriver2/data/{install,_convert_cd_fmv_xa.{bat,sh}} || die
	exeinto "/usr/$(get_libdir)/${PN}"
	doexe "bin/Release/${MY_PN}"
	sed -e "s|@BINDIR@|${EPREFIX}/usr/$(get_libdir)/${PN}|" \
		"${FILESDIR}/${PN}.sh" > "${T}/${PN}" || die
	dobin "${T}/${PN}"

	make_desktop_entry "${PN}" "${MY_PN}" "${PN}" Game
	newicon -s 256 ../.flatpak/icon.png "${PN}.png"
	dodoc ../README.md ../changelog.txt
}

pkg_postinst() {
	xdg_pkg_postinst
	elog "Copy the converted Driver 2 CD data into ~/.local/share/redriver2/DRIVER2"
	elog "after the first start of redriver2. See the installation instructions on"
	elog "converting the FMV and XA audio:"
	elog "https://github.com/OpenDriver2/REDRIVER2/wiki/Installation-instructions"
}
