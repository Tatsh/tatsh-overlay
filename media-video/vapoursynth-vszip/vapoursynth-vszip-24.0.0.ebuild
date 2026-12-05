# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

declare -g -r -A ZBS_DEPENDENCIES=(
	[vapoursynth-4.0.0-jLYMQ3PmAgAVuS7eVi3E1g8dbA165g8YgSbFKguenIyS.tar.gz]='https://github.com/dnjulek/vapoursynth-zig/archive/07137c2f5e336b9cedd9afd74af889ae2cff09d9.tar.gz'
	[zigimg-0.1.0-8_eo2j1pGAA3ArMKhXcipNR-tdjmeWmByLJhOff2A_X4.tar.gz]='https://github.com/zigimg/zigimg/archive/083d0304840a3f5fd547c2e2005148a18886c401.tar.gz'
)
ZIG_SLOT="0.17"

inherit zig

DESCRIPTION="VapourSynth Zig Image Process, a collection of VapourSynth filters"
HOMEPAGE="https://github.com/dnjulek/vapoursynth-zip"
SRC_URI="https://github.com/dnjulek/vapoursynth-zip/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz
	${ZBS_DEPENDENCIES_SRC_URI}"
S="${WORKDIR}/vapoursynth-zip-${PV}"

LICENSE="LGPL-2.1 MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="media-video/vapoursynth"

src_configure() {
	local my_zbs_args=(
		--release=fast
		# Leave stripping to Portage.
		-Dstrip=false
	)
	zig_src_configure
}

src_install() {
	zig_src_install
	# A plugin, not a library: move it where VapourSynth autoloads plugins.
	mkdir -p "${ED}/usr/$(get_libdir)/vapoursynth" || die
	mv "${ED}"/usr/lib*/libvszip.so "${ED}/usr/$(get_libdir)/vapoursynth/" || die
	einstalldocs
}
