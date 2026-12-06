# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit qmake-utils xdg desktop

DESCRIPTION="PE file viewer/editor for Linux, macOS and Windows"
HOMEPAGE="https://github.com/horsicq/XPEViewer"
SRC_URI="https://github.com/horsicq/XPEViewer/releases/download/${PV}/xpeviewer_sourcecode_${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/xpeviewer_sourcecode_${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# capstone and yara are vendored (bundled 3rdparty inside XCapstone/XYara).
# Uses the release sourcecode bundle; the plain tag archive omits the ~60
# first-party git submodules and will not build.
DEPEND="
	dev-qt/qtbase:6[concurrent,gui,network,sql,sqlite,widgets]
	dev-qt/qtsvg:6
"
RDEPEND="${DEPEND}"

src_configure() {
	eqmake6 xpeviewer_source.pro
}

src_install() {
	dobin build/release/xpeviewer
	# The shipped .desktop carries an unsubstituted Version placeholder.
	sed -i -e 's/^Version=#VERSION#/Version=1.0/' LINUX/xpeviewer.desktop || die
	domenu LINUX/xpeviewer.desktop
	insinto /usr/share/icons
	doins -r LINUX/hicolor
	insinto /usr/lib/xpeviewer
	doins -r XStyles/qss XInfoDB/info images
	insinto /usr/lib/xpeviewer/signatures
	doins signatures/crypto.db
}
