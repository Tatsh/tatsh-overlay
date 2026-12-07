# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_NAME="ghidra-watcom-dos"

inherit ghidra-extension

DESCRIPTION="Ghidra Watcom C/C++ calling conventions and function IDs for DOS programs"
HOMEPAGE="https://github.com/DeDaggerate/ghidra-watcom-dos"
# The function ID databases are Git LFS objects, which the tag archive only
# holds pointers to; the release archive carries the real files.
SRC_URI="
	https://github.com/DeDaggerate/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/DeDaggerate/${PN}/releases/download/v${PV}/${PN}.zip -> ${P}-release.zip
"

# The function ID databases are derived from the Watcom 11.0c C library.
LICENSE="Apache-2.0 Watcom-1.0"
KEYWORDS="~amd64"

src_prepare() {
	ghidra-extension_src_prepare

	# Upstream's install.py adds the Watcom compiler specs to the x86 language
	# definitions inside the Ghidra installation, which a package cannot do.
	# Offer them as x86:LE:32:watcom and x86:LE:16:watcom instead, reusing the
	# stock x86 processor files.
	cp "${FILESDIR}/${PN}.ldefs" data/languages/watcom.ldefs || die

	cp "${WORKDIR}/${PN}/data/fidb/"*.fidbf data/fidb/ || die

	# install.py and build-fidb.py modify a Ghidra installation in place.
	rm -r scripts || die
}

pkg_postinst() {
	elog "Import Watcom-compiled DOS programs with the language x86:LE:32:watcom"
	elog "(compiler watcom) or x86:LE:16:watcom (compiler watcom16). Upstream's"
	elog "install.py instead adds those compiler specs to the stock x86 languages."
}
