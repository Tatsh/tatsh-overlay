# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs xdg

DESCRIPTION="Game Boy and Game Boy Color emulator focused on accuracy"
HOMEPAGE="https://sameboy.github.io https://github.com/LIJI32/SameBoy"
SRC_URI="https://github.com/LIJI32/SameBoy/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/SameBoy-${PV}"

# Everything except the iOS and HexFiend directories (not built here) is Expat.
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-libs/glib:2
	media-libs/libpng:0=
	media-libs/libsdl2
	virtual/opengl
	x11-libs/gdk-pixbuf:2
"
RDEPEND="
	${DEPEND}
	x11-libs/gtk+:3
"
BDEPEND="
	dev-util/rgbds
	virtual/pkgconfig
"

src_prepare() {
	default

	# No -Werror (project policy). Keep the -Werror used in compiler
	# feature-detection probes (they must fail on unsupported flags) and only
	# drop it from the real build flags and the native pb12 helper.
	sed -i 's/WARNINGS += -Werror /WARNINGS += /' Makefile || die
	sed -i 's/-std=c99 -Wall -Werror /-std=c99 -Wall /' Makefile || die

	# Upstream hardcodes clang; respect the system toolchain instead.
	sed -i 's/^CC := clang.*/CC ?= cc/' Makefile || die
}

src_compile() {
	# CONF=release (default is debug); native_release would add -march=native,
	# which is avoided here. ENABLE_OPENAL=0 keeps the dep set deterministic.
	# STRIP=true lets Portage handle stripping and debug-symbol splitting.
	emake \
		CC="$(tc-getCC)" \
		CONF=release \
		PREFIX=/usr \
		ENABLE_OPENAL=0 \
		STRIP=true \
		sdl xdg-thumbnailer
}

src_install() {
	emake \
		CC="$(tc-getCC)" \
		CONF=release \
		PREFIX=/usr \
		ENABLE_OPENAL=0 \
		STRIP=true \
		DESTDIR="${D}" \
		install
	einstalldocs
}
