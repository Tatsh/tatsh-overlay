# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Compile and execute C programs from the command line like a script"
HOMEPAGE="https://github.com/ryanmjacobs/c"
SRC_URI="https://github.com/ryanmjacobs/c/archive/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/c-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

src_install() {
	newbin c c
	dodoc README.md
}
