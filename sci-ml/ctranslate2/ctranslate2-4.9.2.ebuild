# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

CPU_FEATURES_COMMIT="8a494eb1e158ec2050e5f699a504fbc9b896a43b"
CXXOPTS_COMMIT="44380e5a44706ab7347f400698c703eb2a196202"
MY_PN="CTranslate2"

DESCRIPTION="Fast inference engine for Transformer models (CPU backend)"
HOMEPAGE="https://opennmt.net/CTranslate2/ https://github.com/OpenNMT/CTranslate2"
SRC_URI="
	https://github.com/OpenNMT/CTranslate2/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/google/cpu_features/archive/${CPU_FEATURES_COMMIT}.tar.gz
		-> cpu_features-${CPU_FEATURES_COMMIT}.tar.gz
	https://github.com/jarro2783/cxxopts/archive/${CXXOPTS_COMMIT}.tar.gz
		-> cxxopts-${CXXOPTS_COMMIT}.tar.gz
"
S="${WORKDIR}/${MY_PN}-${PV}"

# cpu_features is Apache-2.0
LICENSE="MIT Apache-2.0"
SLOT="0/${PV}"
KEYWORDS="~amd64"

DEPEND="
	dev-libs/spdlog:=
	virtual/cblas
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

PATCHES=( "${FILESDIR}/${PN}-system-spdlog.patch" )

src_prepare() {
	local d
	for d in cpu_features cxxopts; do
		rmdir "third_party/${d}" || die
	done
	mv "${WORKDIR}/cpu_features-${CPU_FEATURES_COMMIT}" third_party/cpu_features || die
	mv "${WORKDIR}/cxxopts-${CXXOPTS_COMMIT}" third_party/cxxopts || die
	sed -i -e 's/^cmake_minimum_required(VERSION 3.0)/cmake_minimum_required(VERSION 3.10)/' \
		third_party/cpu_features/CMakeLists.txt || die
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DCTRANSLATE2_SYSTEM_SPDLOG=ON
		# Intel MKL is the upstream default; use the system BLAS.
		-DWITH_MKL=OFF
		-DWITH_OPENBLAS=ON
		-DOPENMP_RUNTIME=COMP
		# Per-ISA kernels for runtime dispatch duplicate the generic ones once
		# CFLAGS enable that ISA (e.g. -march=native); CFLAGS decide instead.
		-DENABLE_CPU_DISPATCH=OFF
		-DBUILD_TESTS=OFF
	)
	cmake_src_configure
}
