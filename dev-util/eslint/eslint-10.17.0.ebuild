# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit nodejs-mod

DESCRIPTION="Find and fix problems in JavaScript code"
HOMEPAGE="https://eslint.org/ https://github.com/eslint/eslint"
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-node_modules.tar.xz"
S="${WORKDIR}/${P}"

LICENSE="MIT"
# Bundled Node.js modules.
LICENSE+=" Apache-2.0 BlueOak-1.0.0 BSD BSD-2 ISC"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=">=net-libs/nodejs-20.19.0"

src_install() {
	nodejs-mod_src_install
	fperms 0755 "/usr/$(get_libdir)/node_modules/${PN}/node_modules/eslint/bin/${PN}.js"
	dosym "../$(get_libdir)/node_modules/${PN}/node_modules/eslint/bin/${PN}.js" "/usr/bin/${PN}"
}
