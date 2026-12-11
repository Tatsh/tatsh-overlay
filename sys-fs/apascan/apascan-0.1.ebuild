# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit flag-o-matic

MY_SHA="efa05cbae48ab4aaa5063acc9dbcd1003b9a2942"

DESCRIPTION="PlayStation 2 hard drive APA partition scanner"
HOMEPAGE="https://github.com/chewi/apascan"
SRC_URI="https://github.com/chewi/apascan/archive/${MY_SHA}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${MY_SHA}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

src_configure() {
	# version() is declared without parameters but called with one.
	append-cflags -std=gnu17
	default
}
