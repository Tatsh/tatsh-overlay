# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1

DESCRIPTION="yt-dlp postprocessor plugin to apply ReplayGain tags"
HOMEPAGE="https://github.com/Eboreg/yt-dlp-replaygain"
SRC_URI="https://github.com/Eboreg/yt-dlp-replaygain/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${P}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	net-misc/yt-dlp[${PYTHON_USEDEP}]
"
