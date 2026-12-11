# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8
PYTHON_COMPAT=( python3_{11..14} )
inherit cmake python-single-r1 wrapper

MY_SHA="3c60e6f03cbbaaabeaa1f3165247ed3120f23c3e"

DESCRIPTION="Dreamcast/Naomi SH-4 static recompilation framework"
HOMEPAGE="https://github.com/sp00nznet/dcrecomp"
SRC_URI="https://github.com/sp00nznet/${PN}/archive/${MY_SHA}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${MY_SHA}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RDEPEND="${PYTHON_DEPS}"

PATCHES=( "${FILESDIR}/${PN}-posix-time.patch" )

src_prepare() {
	sed -e 's/ -O2 / /' -i CMakeLists.txt || die
	python_fix_shebang tools
	cmake_src_prepare
}

src_configure() {
	# The core is only built here to run its self-test; games build their own copy.
	local mycmakeargs=(
		-DCMAKE_DISABLE_FIND_PACKAGE_GLEW=ON
		-DCMAKE_DISABLE_FIND_PACKAGE_OpenGL=ON
		-DCMAKE_DISABLE_FIND_PACKAGE_SDL2=ON
	)
	cmake_src_configure
}

src_install() {
	insinto "/usr/share/${PN}"
	doins -r CMakeLists.txt include src
	exeinto "/usr/share/${PN}/tools"
	doexe tools/*.py
	local tool
	for tool in tools/*.py; do
		tool="${tool#tools/}"
		make_wrapper "${PN}-${tool%.py}" "${EPREFIX}/usr/share/${PN}/tools/${tool}"
	done
	einstalldocs
	dodoc -r docs
}
