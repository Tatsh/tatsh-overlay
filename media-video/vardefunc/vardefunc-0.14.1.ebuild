# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Vardë's VapourSynth functions"
HOMEPAGE="https://github.com/Ichunjo/vardefunc https://pypi.org/project/vardefunc/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# vs-jetpack's denoise extra (bm3d, dfttest2, mvtools, ...) is only needed by
# the functions that call those plugins.
# shellcheck disable=SC2016
RDEPEND=">=media-video/vapoursynth-79[${PYTHON_SINGLE_USEDEP}]
	>=media-video/vapoursynth-cambi-1.4.0
	>=media-video/vapoursynth-zsmooth-0.20.0
	>=media-video/vs-jetpack-3.0.0[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/numpy-2.5.0[${PYTHON_USEDEP}]
		>=dev-python/pyparsebluray-0.2.0[${PYTHON_USEDEP}]
		>=dev-python/pytimeconv-0.0.2[${PYTHON_USEDEP}]
	')"

src_prepare() {
	distutils-r1_src_prepare
	# The version comes from git through versioningit; the sdist has none.
	sed -e "s/^dynamic = \[\"version\"\]/version = \"${PV}\"/" -i pyproject.toml || die
}
