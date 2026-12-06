# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="SNES ROM header checker and fixer"
HOMEPAGE="https://github.com/Optiroc/SuperFamicheck"
SRC_URI="https://github.com/Optiroc/SuperFamicheck/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/SuperFamicheck-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

src_install() {
	# Upstream CMakeLists has no install() rule.
	dobin "${BUILD_DIR}"/superfamicheck
	einstalldocs
}
