# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

declare -g -r -A ZBS_DEPENDENCIES=(
	[vapoursynth-4.0.0-jLYMQ2SPAgCbH6_Kr5k8EUde77slXphbfx6P31vl3abc.tar.gz]='https://github.com/dnjulek/vapoursynth-zig/archive/344caabeae1f4168b69ea6975d6ef244583e7c63.tar.gz'
)
ZIG_SLOT="0.15"

inherit zig

DESCRIPTION="Cross-platform video smoothing functions for VapourSynth, written in Zig"
HOMEPAGE="https://github.com/adworacz/zsmooth"
SRC_URI="https://github.com/adworacz/zsmooth/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz
	${ZBS_DEPENDENCIES_SRC_URI}"
S="${WORKDIR}/zsmooth-${PV}"

LICENSE="LGPL-2.1 MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="sci-libs/fftw:3.0=[threads]"
RDEPEND="${DEPEND}
	media-video/vapoursynth"

PATCHES=(
	# Instead of the Zig fork of FFTW.
	"${FILESDIR}/${PN}-system-fftw.patch"
)

src_prepare() {
	zig_src_prepare
	# Leave stripping to Portage.
	sed -e 's/.strip = optimize == .ReleaseFast,/.strip = false,/' -i build.zig || die
}

src_configure() {
	local my_zbs_args=(
		--release=fast
	)
	zig_src_configure
}

src_install() {
	zig_src_install
	# A plugin, not a library: move it where VapourSynth autoloads plugins.
	mkdir -p "${ED}/usr/$(get_libdir)/vapoursynth" || die
	mv "${ED}"/usr/lib*/libzsmooth.so "${ED}/usr/$(get_libdir)/vapoursynth/" || die
	einstalldocs
}
