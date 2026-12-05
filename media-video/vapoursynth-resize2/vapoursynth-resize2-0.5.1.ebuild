# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit flag-o-matic meson

# resize2 builds its own patched zimg (custom kernels, blur and forced
# resizing), so it cannot use media-libs/zimg.
ZIMG_SHA="1ad1895d5ff0bbe69c61243f9996aede713d1b5f"
GRAPHENGINE_SHA="cb5b2ce13384ec2491f0c37256ea210034799f69"

DESCRIPTION="zimg-based VapourSynth resizer with custom kernels, blur and forced resizing"
HOMEPAGE="https://github.com/Jaded-Encoding-Thaumaturgy/vapoursynth-resize2"
SRC_URI="https://github.com/Jaded-Encoding-Thaumaturgy/${PN}/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/sekrit-twc/zimg/archive/${ZIMG_SHA}.tar.gz -> zimg-${ZIMG_SHA}.tar.gz
	https://github.com/sekrit-twc/graphengine/archive/${GRAPHENGINE_SHA}.tar.gz
		-> graphengine-${GRAPHENGINE_SHA}.tar.gz"

LICENSE="LGPL-2.1 WTFPL-2"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="media-video/vapoursynth"
RDEPEND="${DEPEND}"

PATCHES=(
	"${FILESDIR}/${PN}-system-vapoursynth.patch"
)

src_prepare() {
	# What the zimg wrap would download: zimg with graphengine inside it, the
	# Meson files from packagefiles and its patch.
	local zimg="subprojects/zimg"
	mv "${WORKDIR}/zimg-${ZIMG_SHA}" "${zimg}" || die
	rmdir "${zimg}/graphengine" || die
	mv "${WORKDIR}/graphengine-${GRAPHENGINE_SHA}" "${zimg}/graphengine" || die
	cp subprojects/packagefiles/zimg/meson{.build,_options.txt} "${zimg}/" || die
	pushd "${zimg}" >/dev/null || die
	eapply "${S}/subprojects/packagefiles/zimg/0001.patch"
	popd >/dev/null || die
	default
}

src_configure() {
	# resize.cpp reads a double through an unsigned long long reference.
	append-flags -fno-strict-aliasing
	# zimg::CPUClass has more members where ZIMG_X86 is defined (zimg's own
	# sources) than in resize.cpp, which LTO reports as an ODR violation.
	filter-lto
	meson_src_configure
}
