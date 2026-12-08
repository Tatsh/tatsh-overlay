# Copyright 2020-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Plugin to let the emulator communicate with the controllers directly"
HOMEPAGE="https://www.raphnet-tech.com/products/raphnetraw/index.php"
# v1.1.1 is untagged and not on the download page; this commit is the release plus its notes.
COMMIT="551360d89221cfb5183d2839d108e3e8bd326a9a"
SRC_URI="https://github.com/raphnet/${PN}/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${COMMIT}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64 ~ppc64 ~x86"

DEPEND="dev-libs/hidapi"
RDEPEND="${DEPEND}"

src_prepare() {
	touch src/config.h
	default
}

src_compile() {
	cd projects/unix || die
	emake OPTFLAGS="${CFLAGS}" WARNFLAGS= all
}

src_install() {
	insinto "/usr/$(get_libdir)/mupen64plus"
	doins "projects/unix/${PN}.so"
	einstalldocs
}
