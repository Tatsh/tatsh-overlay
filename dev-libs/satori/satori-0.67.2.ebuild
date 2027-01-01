# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

NODEJS_EXTRA_FILES="layout.wasm"
# The vendored tree holds only production dependencies.
NODEJS_SKIP_PRUNE=1

inherit nodejs-mod

DESCRIPTION="Library to convert HTML and CSS to SVG"
HOMEPAGE="https://github.com/vercel/satori"
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-node_modules.tar.xz"

LICENSE="MPL-2.0 MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="net-libs/nodejs"

src_compile() {
	# The npm tarball ships dist/ built.
	:
}
