# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo optfeature toolchain-funcs

MY_SHA="699b169a9b41a977e8a9ab4d4d94f78c18adb7ab"

DESCRIPTION="Create decrypted Triforce images from binaries and CHDs"
HOMEPAGE="https://github.com/FIX94/triforce-iso-extract"
SRC_URI="https://github.com/FIX94/triforce-iso-extract/archive/${MY_SHA}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${MY_SHA}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

PATCHES=( "${FILESDIR}/${PN}-posix.patch" )

src_compile() {
	# shellcheck disable=SC2086
	edo "$(tc-getCC)" ${CFLAGS} ${CPPFLAGS} ${LDFLAGS} -o TriIsoExtract main.c des.c
}

src_install() {
	dobin TriIsoExtract
	einstalldocs
}

pkg_postinst() {
	optfeature "extracting CHD images" games-emulation/mame
}
