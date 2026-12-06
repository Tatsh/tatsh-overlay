# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop qmake-utils xdg

DESCRIPTION="ELF file viewer/editor for Linux, macOS and Windows"
HOMEPAGE="https://github.com/horsicq/XELFViewer"
SRC_URI="https://github.com/horsicq/XELFViewer/releases/download/${PV}/xelfviewer_sourcecode_${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/xelfviewer_sourcecode_${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# capstone and yara are vendored (bundled 3rdparty inside XCapstone/XYara).
DEPEND="
	dev-qt/qtbase:6[concurrent,gui,network,sql,sqlite,widgets]
	dev-qt/qtsvg:6
"
RDEPEND="${DEPEND}"

PATCHES=( "${FILESDIR}/${PN}-qt6-qregularexpression.patch" )

src_prepare() {
	# The release source bundle ships CRLF line endings; normalise the file the
	# patch touches so eapply does not reject on "different line endings".
	sed -i 's/\r$//' XOptions/xoptions.cpp || die
	default
}

src_configure() {
	eqmake6 xelfviewer_source.pro
}

src_install() {
	dobin build/release/xelfviewer
	domenu LINUX/xelfviewer.desktop
	insinto /usr/share/icons
	doins -r LINUX/hicolor
	insinto /usr/lib/xelfviewer
	doins -r XStyles/qss
	insinto /usr/lib/xelfviewer/signatures
	doins signatures/crypto.db
}
