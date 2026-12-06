# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1

DESCRIPTION="yt-dlp postprocessor plugin to set file mtime from a datetime value"
HOMEPAGE="https://github.com/bradenhilton/yt-dlp-FixupMtime"
SRC_URI="https://github.com/bradenhilton/yt-dlp-FixupMtime/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/yt-dlp-FixupMtime-${PV}"

LICENSE="Unlicense"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	net-misc/yt-dlp[${PYTHON_USEDEP}]
"

distutils_enable_tests pytest
