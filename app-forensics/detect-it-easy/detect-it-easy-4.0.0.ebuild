# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic xdg

DESCRIPTION="File type identifier and packer/protector detector (DiE)"
HOMEPAGE="https://github.com/horsicq/Detect-It-Easy https://github.com/horsicq/DIE-engine"
# The release's source archive includes the 58 submodules.
SRC_URI="https://github.com/horsicq/DIE-engine/releases/download/${PV}/die_sourcecode_${PV}.tar.gz"
S="${WORKDIR}/die_sourcecode_${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-qt/qtbase:6[concurrent,gui,network,widgets]
	dev-qt/qtdeclarative:6
"
RDEPEND="${DEPEND}"
BDEPEND="dev-qt/qttools:6[linguist]"

src_prepare() {
	# "Version" is the desktop entry specification's version.
	sed -i -e '/^Version=/d' res/linux/die.desktop.in || die
	cmake_src_prepare
}

src_configure() {
	# The bundled decompressors (XArchive) violate the One Definition Rule.
	filter-lto
	local mycmakeargs=(
		# The database comes with the package; the updater would write into
		# the installed resources.
		-DDIE_BUILD_UPDATER=OFF
	)
	cmake_src_configure
}
