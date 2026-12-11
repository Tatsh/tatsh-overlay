# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo toolchain-funcs

MY_SHA="8f1999661c1b50d56ce53176e2b1b318eb8f4c94"

DESCRIPTION="Verify Triforce arcade images and patch in matching headers"
HOMEPAGE="https://github.com/FIX94/triforce-header-patcher"
SRC_URI="https://github.com/FIX94/triforce-header-patcher/archive/${MY_SHA}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${MY_SHA}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

PATCHES=( "${FILESDIR}/${PN}-posix.patch" )

src_compile() {
	# shellcheck disable=SC2086
	edo "$(tc-getCC)" ${CFLAGS} ${CPPFLAGS} ${LDFLAGS} -o TriHdrPatcher main.c sha1.c
}

src_install() {
	dobin TriHdrPatcher
	einstalldocs
}
