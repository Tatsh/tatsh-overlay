# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..14} )

inherit cmake python-any-r1

MY_COMMIT="f102b82381f3f11cee113d16374c87091db039d9"

DESCRIPTION="Tools for reverse engineering NVIDIA GPUs"
HOMEPAGE="https://github.com/envytools/envytools"
SRC_URI="https://github.com/envytools/envytools/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${MY_COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# Optional subdirectories (nva, hwtest, vdpow, demmt) build only when their
# libraries are found; they are depended on to build the full tool suite.
DEPEND="
	dev-libs/libxml2:2
	sys-libs/libseccomp
	x11-libs/libdrm
	x11-libs/libpciaccess
	x11-libs/libvdpau
	x11-libs/libX11
	x11-libs/libXext
"
RDEPEND="${DEPEND}"
BDEPEND="
	${PYTHON_DEPS}
	sys-devel/bison
	sys-devel/flex
	virtual/pkgconfig
"
# cupti_trace needs CUDA and is left out; every other tool builds from the
# dependencies above. python3 generates register-database headers at build time.
