# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

MY_PN="perfect_dark"
MY_COMMIT="a4b58e6dd14d5842d588e9841efa8bceb8b86fc3"

DESCRIPTION="Native PC port of the Nintendo 64 game Perfect Dark"
HOMEPAGE="https://github.com/perfect-dark-pc-port/perfect_dark"
SRC_URI="https://github.com/perfect-dark-pc-port/${MY_PN}/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_PN}-${MY_COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libglvnd
	media-libs/libsdl2
	virtual/zlib
"
RDEPEND="${DEPEND}"

src_install() {
	# Upstream defines no install() rules; the build only emits the binary.
	# The user supplies their own Perfect Dark ROM at runtime, placed in
	# ~/.local/share/perfectdark/pd.ntsc-final.z64 (see README).
	dobin "${BUILD_DIR}/pd.$(uname -m)"
	einstalldocs
}
