# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

MODELS=( drunet_color drunet_deblocking_color drunet_deblocking_gray drunet_gray )

DESCRIPTION="DPIR (Deep Plug-and-Play Image Restoration) for VapourSynth"
HOMEPAGE="https://github.com/HolyWu/vs-dpir"
SRC_URI="https://github.com/HolyWu/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
for _m in "${MODELS[@]}"; do
	SRC_URI+=" https://github.com/HolyWu/${PN}/releases/download/model/${_m}.pth -> ${PN}-${_m}.pth"
done
unset _m

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# Inference runs on CUDA only. TensorRT (trt=True) is optional.
# shellcheck disable=SC2016
RDEPEND="media-video/vapoursynth[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/requests[${PYTHON_USEDEP}]
		dev-python/tqdm[${PYTHON_USEDEP}]
		>=sci-ml/pytorch-2.6.0[cuda(-),${PYTHON_USEDEP}]
	')"

src_unpack() {
	unpack "${P}.gh.tar.gz"
	# The models, under the names vsdpir looks for.
	mkdir "${WORKDIR}/models" || die
	local m
	for m in "${MODELS[@]}"; do
		cp "${DISTDIR}/${PN}-${m}.pth" "${WORKDIR}/models/${m}.pth" || die
	done
}

python_install() {
	distutils-r1_python_install
	# Installed where vsdpir looks for them, so it never downloads into the
	# installed package.
	python_moduleinto vsdpir/models
	python_domodule "${WORKDIR}"/models/*.pth
}
