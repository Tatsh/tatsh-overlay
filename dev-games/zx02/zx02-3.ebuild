# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="Optimal data compressor using the ZX0 algorithm for 8-bit systems"
HOMEPAGE="https://github.com/dmsc/zx02"
SRC_URI="https://github.com/dmsc/zx02/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${P}"

LICENSE="MIT BSD"
SLOT="0"
KEYWORDS="~amd64"

src_compile() {
	emake CC="$(tc-getCC)" CFLAGS="${CFLAGS}"
}

src_install() {
	dobin build/zx02 build/dzx02
	einstalldocs
}
