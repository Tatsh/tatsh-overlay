# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..14} )
DISTUTILS_USE_PEP517=setuptools
PYPI_PN="scenedetect"

inherit distutils-r1 pypi

DESCRIPTION="Intelligent scene cut detection and video splitting tool and library"
HOMEPAGE="https://github.com/Breakthrough/PySceneDetect"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"
IUSE="ffmpeg"

RDEPEND="
	dev-python/click[${PYTHON_USEDEP}]
	dev-python/numpy[${PYTHON_USEDEP}]
	dev-python/platformdirs[${PYTHON_USEDEP}]
	dev-python/tqdm[${PYTHON_USEDEP}]
	media-libs/opencv[python,${PYTHON_USEDEP}]
	ffmpeg? (
		dev-python/av[${PYTHON_USEDEP}]
		media-video/ffmpeg
	)
"
