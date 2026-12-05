# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LLVM_COMPAT=( {20..22} )

inherit flag-o-matic llvm-r2 meson

MY_PN="akarin-vapoursynth-plugin"

DESCRIPTION="VapourSynth plugin with an LLVM JIT Expr, Select, PropExpr, Text and Tmpl"
HOMEPAGE="https://github.com/Jaded-Encoding-Thaumaturgy/akarin-vapoursynth-plugin"
SRC_URI="https://github.com/Jaded-Encoding-Thaumaturgy/${MY_PN}/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz"
S="${WORKDIR}/${MY_PN}-${PV}"

LICENSE="LGPL-3"
SLOT="0"
KEYWORDS="~amd64"

# shellcheck disable=SC2016
DEPEND="media-video/vapoursynth
	$(llvm_gen_dep 'llvm-core/llvm:${LLVM_SLOT}=')"
RDEPEND="${DEPEND}"

PATCHES=(
	"${FILESDIR}/${PN}-system-vapoursynth.patch"
)

src_configure() {
	# The Reactor JIT reads floats through integer pointers.
	append-flags -fno-strict-aliasing
	local emesonargs=(
		-Dstatic-llvm=false
	)
	meson_src_configure
}

src_install() {
	# The build does not install the plugin.
	exeinto "/usr/$(get_libdir)/vapoursynth"
	doexe "${BUILD_DIR}/libakarin.so"
	dodoc README.md
}
