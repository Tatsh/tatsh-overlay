# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Remove old snapshots from one or more ZFS pools"
HOMEPAGE="https://github.com/bahamas10/zfs-prune-snapshots"
SRC_URI="https://github.com/bahamas10/${PN}/archive/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="sys-fs/zfs"

src_install() {
	dobin "${PN}"
	doman "man/${PN}.1"
	dodoc README.md
}
