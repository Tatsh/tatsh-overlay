# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="kageru's collection of VapourSynth functions"
HOMEPAGE="https://github.com/Irrational-Encoding-Wizardry/kagefunc https://pypi.org/project/kagefunc/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# Plugins are only needed by the functions that call them (descale for
# inverse_scale, fmtconv, ...). fvsfunc, used by inverse_scale(mask_detail=True)
# and mask_descale(zones=...), has no licence and is not packaged.
RDEPEND="media-video/mvsfunc[${PYTHON_SINGLE_USEDEP}]
	media-video/vapoursynth[${PYTHON_SINGLE_USEDEP}]
	media-video/vapoursynth-descale
	dev-python/vsutil[${PYTHON_SINGLE_USEDEP}]"

PATCHES=(
	"${FILESDIR}/${PN}-lazy-fvsfunc.patch"
)
