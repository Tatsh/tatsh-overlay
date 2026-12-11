# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

MY_SHA="7ea523a4149daf1f1c4d8b099c2b3584f973d086"

DESCRIPTION="Rowhammer fuzzer for TRR-protected DDR4 memory"
HOMEPAGE="https://github.com/vusec/trrespass"
SRC_URI="https://github.com/vusec/trrespass/archive/${MY_SHA}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${MY_SHA}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

PATCHES=( "${FILESDIR}/${PN}-open-mode.patch" )

src_prepare() {
	default
	# shellcheck disable=SC2016
	sed -e 's/ -ggdb//' -e 's|\$(PWD)/data/|data/|' -e '/^LDFLAGS=$/d' \
		-e 's/^CFLAGS=/CFLAGS=$(CXXFLAGS) /' -i {drama,hammersuite}/Makefile || die
}

src_compile() {
	local d
	for d in drama hammersuite; do
		emake -C "${d}" CXX="$(tc-getCXX)"
	done
}

src_install() {
	newbin drama/obj/tester trrespass-drama
	newbin hammersuite/obj/tester trrespass-hammersuite
	dodoc README.md hammersuite/hugepage.sh
	newdoc drama/README.md README-drama.md
	newdoc hammersuite/README.md README-hammersuite.md
}

pkg_postinst() {
	elog "trrespass-hammersuite needs 1 GiB huge pages mounted on hugetlbfs."
	elog "See ${EROOT}/usr/share/doc/${PF}/hugepage.sh for the setup steps."
}
