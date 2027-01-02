# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="HFS, HFS+, APFS, FileVault 2, sparsebundle and Time Machine explorer"
HOMEPAGE="https://github.com/cwmoriarty/apple-explorer"
SRC_URI="https://github.com/cwmoriarty/apple-explorer/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+fuse test"
RESTRICT="!test? ( test )"

RDEPEND="fuse? ( sys-fs/fuse:3= )"
DEPEND="${RDEPEND}"
BDEPEND="fuse? ( virtual/pkgconfig )"

PATCHES=( "${FILESDIR}/${PN}-ldflags.patch" )

MOUNT_HELPERS=( apple-explorer apfs hfsplus-tm hfs-aex sparsebundle dmg )

src_compile() {
	local myemakeargs=(
		CC="$(tc-getCC)"
		AR="$(tc-getAR)"
		WITH_FUSE="$(usex fuse 1 0)"
	)
	if use fuse; then
		myemakeargs+=(
			FUSE_CFLAGS="$($(tc-getPKG_CONFIG) --cflags fuse3)"
			FUSE_LIBS="$($(tc-getPKG_CONFIG) --libs fuse3)"
		)
	fi
	emake "${myemakeargs[@]}"
}

src_test() {
	emake CC="$(tc-getCC)" AR="$(tc-getAR)" WITH_FUSE=0 check
}

src_install() {
	# The static library and header are for embedding; nothing links them from the system.
	dobin build/apple-explorer
	if use fuse; then
		dobin build/apple-explorer-mount
		local h
		for h in "${MOUNT_HELPERS[@]}"; do
			dosym -r /usr/bin/apple-explorer-mount "/usr/sbin/mount.${h}"
		done
	fi
	dodoc README.md
}
