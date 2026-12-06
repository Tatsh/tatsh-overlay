# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="FileSystem Monitor utility using fanotify and inotify"
HOMEPAGE="https://github.com/nowsecure/fsmon"
SRC_URI="https://github.com/nowsecure/fsmon/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

src_compile() {
	emake CC="$(tc-getCC)"
}

src_install() {
	emake install DESTDIR="${D}" PREFIX="${EPREFIX}/usr"
	einstalldocs
}
