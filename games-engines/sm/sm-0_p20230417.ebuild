# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

MY_COMMIT="578f90b3cc49557bb70060ad033bb90b8cf8ac50"

DESCRIPTION="Reverse-engineered reimplementation of Super Metroid"
HOMEPAGE="https://github.com/snesrev/sm"
SRC_URI="https://github.com/snesrev/sm/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${MY_COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="media-libs/libsdl2[opengl,video]"
RDEPEND="${DEPEND}
	media-libs/libglvnd"

src_compile() {
	# Upstream's default CFLAGS force -O2 and -Werror; replicate only the
	# flags the build genuinely needs (SDL2 cflags, the volume-mixer define
	# and -I.) and keep -fno-strict-aliasing, which the generated code relies
	# on. The SDL2 libraries are added by the Makefile's own SDLFLAGS.
	emake CC="$(tc-getCC)" \
		CFLAGS="${CFLAGS} -fno-strict-aliasing -DSYSTEM_VOLUME_MIXER_AVAILABLE=0 -I. $($(tc-getPKG_CONFIG) --cflags sdl2)" \
		LDFLAGS="${LDFLAGS}"
}

src_install() {
	dobin sm
	insinto "/usr/share/${PN}"
	doins sm.ini
	dodoc README.md BUILDING.md
}

pkg_postinst() {
	elog "sm needs an original Super Metroid ROM named sm.smc in the working"
	elog "directory it is launched from, and it reads sm.ini from there (an"
	elog "example copy is installed in ${EROOT}/usr/share/${PN}). Save data is"
	elog "written to a saves/ subdirectory of the working directory."
	elog
	elog "This is an early-stage reimplementation that runs itself alongside"
	elog "the original ROM frame by frame to detect mismatches."
}
