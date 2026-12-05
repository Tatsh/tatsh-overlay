# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit nodejs-mod

DESCRIPTION="Deobfuscate, unminify and unpack bundled JavaScript"
HOMEPAGE="https://webcrack.netlify.app/ https://github.com/j4k0xb/webcrack"
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-node_modules.tar.xz"
S="${WORKDIR}/${P}"
LICENSE="Apache-2.0 CC-BY-4.0 ISC MIT"
SLOT="0"
KEYWORDS="~amd64"

# isolated-vm is compiled against the V8 of the installed Node.js. The tarball
# overrides webcrack's isolated-vm 6 pin with 7, the first release to build
# against Node.js newer than 24.
DEPEND=">=net-libs/nodejs-24:="
RDEPEND="${DEPEND}"

src_prepare() {
	local ivm=node_modules/isolated-vm
	# Use the addon built here, not the bundled prebuilt ones, and skip the
	# example addon, which the eclass would otherwise try to build too.
	rm -r "${ivm}"/{native-example,prebuilds} "${ivm}"/isolated-vm-*.tgz || die
	sed -i -e '0,/^#include/s//#include <cstdint>\n#include/' "${ivm}/src/lib/timer.h" || die
	nodejs-mod_src_prepare
}

src_install() {
	nodejs-mod_src_install
	fperms 0755 "/usr/$(get_libdir)/node_modules/${PN}/node_modules/${PN}/src/cli-wrapper.js"
	dosym "../$(get_libdir)/node_modules/${PN}/node_modules/${PN}/src/cli-wrapper.js" "/usr/bin/${PN}"
}
