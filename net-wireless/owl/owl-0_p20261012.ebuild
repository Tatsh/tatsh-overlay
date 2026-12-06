# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

OWL_COMMIT="0ee3263f944ea721c355f826aa90d636d012a512"
# The radiotap submodule, pinned by owl's .gitmodules state.
RADIOTAP_COMMIT="94984dd829a605a2d7af55241145c159607f3b30"

DESCRIPTION="Open Apple Wireless Direct Link (AWDL) implementation"
HOMEPAGE="https://github.com/seemoo-lab/owl"
SRC_URI="https://github.com/seemoo-lab/${PN}/archive/${OWL_COMMIT}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/radiotap/radiotap-library/archive/${RADIOTAP_COMMIT}.tar.gz
		-> radiotap-library-${RADIOTAP_COMMIT}.gh.tar.gz"
S="${WORKDIR}/${PN}-${OWL_COMMIT}"

LICENSE="GPL-3 ISC"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-libs/libev
	dev-libs/libnl:3
	net-libs/libpcap
"
RDEPEND="${DEPEND}"

src_prepare() {
	# github archives omit submodules; supply the radiotap sources owl builds.
	cp "${WORKDIR}/radiotap-library-${RADIOTAP_COMMIT}"/{radiotap.c,radiotap.h,radiotap_iter.h,platform.h} \
		radiotap/ || die

	# googletest is a submodule and is only needed for the test binaries.
	sed -i -e '/add_subdirectory(googletest)/d' -e '/add_subdirectory(tests)/d' \
		-e 's/cmake_minimum_required(VERSION 3.5)/cmake_minimum_required(VERSION 3.10)/' \
		CMakeLists.txt || die

	cmake_src_prepare
}

src_configure() {
	# Link the awdl and radiotap libraries into the daemon instead of
	# installing private shared objects it would need on RUNPATH.
	local mycmakeargs=( -DBUILD_SHARED_LIBS=OFF )
	cmake_src_configure
}

src_install() {
	cmake_src_install
	dodoc README.md
}
