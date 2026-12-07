# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop qmake-utils xdg

DESCRIPTION="Cross-platform dual-panel file manager with Qt and terminal interfaces"
HOMEPAGE="https://github.com/VioletGiraffe/file-commander"
# The tag archive lacks the ten submodules (the author's libraries, the
# bundled KSyntaxHighlighting copy and tvision).
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-full.tar.xz"

# The libraries are Apache-2.0, MIT and LGPL-3 (qtutils); tvision is MIT on
# top of the freely distributable Borland Turbo Vision sources.
LICENSE="Apache-2.0 LGPL-3 MIT freedist"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-qt/qtbase:6[gui,network,widgets]
	dev-qt/qtsvg:6
	sys-libs/ncurses:=
"
RDEPEND="${DEPEND}"

src_prepare() {
	default
	# Respect the user's flags: no forced LTO, -O3, ccache or -Werror.
	find . \( -name '*.pro' -o -name '*.pri' \) -exec sed -i -E \
		-e 's/ -Werror=[a-z-]+//g' -e 's/ -pedantic-errors//g' \
		-e '/flto/d' -e '/ccache/d' -e 's/ optimize_full//' {} + || die
}

src_configure() {
	eqmake6 CONFIG+=release file-commander.pro
}

src_install() {
	# The plugins are loaded from the executable's directory.
	local dir
	dir="/usr/$(get_libdir)/${PN}"
	exeinto "${dir}"
	doexe bin/release/{FileCommander,fcterm}
	# One file per plugin: every regular file matching *plugin_*.so* is loaded.
	local plugin
	for plugin in bin/release/libplugin_*.so; do
		newexe "$(readlink -f "${plugin}")" "${plugin##*/}"
	done
	dosym -r "${dir}/FileCommander" /usr/bin/FileCommander
	dosym -r "${dir}/fcterm" /usr/bin/fcterm

	domenu installer/linux/{file_commander,fcterm}.desktop
	newicon -s 256 qt-app/resources/file_commander.png file_commander.png
	dodoc README.md
}
