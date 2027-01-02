# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools

DESCRIPTION="TestDisk and PhotoRec fork with undo snapshots and Apple/Linux FS browsing"
HOMEPAGE="https://cwmoriarty.github.io/TestDisk-NG/ https://github.com/cwmoriarty/TestDisk-NG"
SRC_URI="https://github.com/cwmoriarty/TestDisk-NG/archive/refs/tags/v${PV}-ng.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/TestDisk-NG-${PV}-ng"

LICENSE="GPL-2+ MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="jpeg ntfs +sudo test"
RESTRICT="!test? ( test )"

QA_CONFIG_IMPL_DECL_SKIP=(
	'ntfs_mbstoucs' # configure script checking NTFS, has fallbacks
)

# third_party/apple_explorer is a patched copy of sys-fs/apple-explorer, built in as a static
# library; third_party/legacyfs is not packaged separately. Both stay bundled.
DEPEND="
	sys-apps/util-linux
	sys-fs/e2fsprogs
	sys-libs/ncurses:=
	virtual/zlib:=
	jpeg? ( media-libs/libjpeg-turbo:= )
	ntfs? ( sys-fs/ntfs3g:= )
	sudo? ( app-admin/sudo )
"
RDEPEND="${DEPEND}"

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	local myconf=(
		--disable-qt
		--without-ewf
		--without-ntfs
		--without-reiserfs
		--with-zlib
		"$(use_enable sudo)"
		"$(use_with jpeg)"
		"$(use_with ntfs ntfs3g)"
	)
	econf "${myconf[@]}"
}

src_install() {
	default
	# Coexist with app-admin/testdisk: drop upstream's testdisk/photorec and *-ng.8 symlinks,
	# and give the programs and manual pages it also owns an -ng name.
	find "${ED}/usr/bin" "${ED}/usr/share/man" -type l -delete || die
	mv "${ED}"/usr/bin/fidentify{,-ng} || die
	local page
	while IFS= read -r -d '' page; do
		mv "${page}" "${page%.8}-ng.8" || die
	done < <(find "${ED}/usr/share/man" -name '*.8' -print0)
	rm "${ED}/usr/share/doc/${PF}/COPYING" || die
}
