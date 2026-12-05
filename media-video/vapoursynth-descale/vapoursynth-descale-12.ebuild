# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit meson

DESCRIPTION="VapourSynth plugin to undo upscaling"
HOMEPAGE="https://github.com/Jaded-Encoding-Thaumaturgy/vapoursynth-descale"
SRC_URI="https://github.com/Jaded-Encoding-Thaumaturgy/${PN}/archive/refs/tags/r${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-r${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="media-video/vapoursynth"
RDEPEND="${DEPEND}"

PATCHES=(
	"${FILESDIR}/${PN}-system-vapoursynth.patch"
)
