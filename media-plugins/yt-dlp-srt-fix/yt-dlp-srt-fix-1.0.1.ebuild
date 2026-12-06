# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

DESCRIPTION="yt-dlp postprocessor plugin to fix broken SRT subtitles"
HOMEPAGE="https://github.com/bindestriche/srt_fix"
SRC_URI="https://github.com/bindestriche/srt_fix/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/srt_fix-${PV}"

LICENSE="Unlicense"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="net-misc/yt-dlp[${PYTHON_USEDEP}]"
