# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

MY_COMMIT="6dff9c7d8972e546bb0fed266b2921b56e612cbf"

DESCRIPTION="Lightweight MIPS recompiler (dynarec) library"
HOMEPAGE="https://github.com/pcercuei/lightrec"
SRC_URI="https://github.com/pcercuei/lightrec/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${MY_COMMIT}"

LICENSE="LGPL-2.1+"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="dev-libs/lightning"
RDEPEND="${DEPEND}"
