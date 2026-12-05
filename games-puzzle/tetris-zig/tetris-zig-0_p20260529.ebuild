# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Codeberg only serves archives to logged-in users, so these Git dependencies
# (made with git archive) are in the deps tarball. tetris pins translate-c for
# a Zig 0.17 development snapshot; this is its last commit for Zig 0.17
# (5c31f38), with the aro that commit pins.
declare -g -r -A ZBS_DEPENDENCIES=(
	[translate_c-0.0.0-Q_BUWo5NBwB68fI9lsRU6WtgtSy9jS5M3hCFAjSrnY78.tar.gz]=''
	[aro-0.0.0-JSD1QhOCNwCW5o94op15fl8SHmCMJbBf1cSWXUcpicml.tar.gz]=''
)
ZIG_SLOT="0.17"

inherit zig

SHA="0fa8f152850b2105843928ced882dc9fe5f800f3"

DESCRIPTION="Simple Tetris clone written in Zig"
HOMEPAGE="https://github.com/andrewrk/tetris"
SRC_URI="https://github.com/andrewrk/tetris/archive/${SHA}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-deps.tar.xz"
S="${WORKDIR}/tetris-${SHA}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="media-libs/glfw
	media-libs/libepoxy"
RDEPEND="${DEPEND}"

src_unpack() {
	# zig_src_unpack only runs "zig fetch" when a dependency has a URL; here
	# they all come from the deps tarball.
	ZBS_DEPENDENCIES_SRC_URI="${P}-deps.tar.xz" zig_src_unpack
}

src_prepare() {
	zig_src_prepare
	sed -e 's/208e09734fc712dd5500a155963294909f6aa17a/5c31f38abf3aba28535ea545a2f393716c553d2c/' \
		-e 's/translate_c-0.0.0-Q_BUWoEPBwB-xydoDwKm08QUI4uhaLKepIFHJOLxWMll/translate_c-0.0.0-Q_BUWo5NBwB68fI9lsRU6WtgtSy9jS5M3hCFAjSrnY78/' \
		-i build.zig.zon || die
	# Zig 0.17.0 renamed the optimize modes.
	sed -e 's/\.ReleaseFast\b/.fast/g' -e 's/\.ReleaseSafe\b/.safe/g' \
		-e 's/\.ReleaseSmall\b/.small/g' -e 's/\.Debug\b/.debug/g' -i src/*.zig || die
}

src_configure() {
	local my_zbs_args=(
		--release=fast
	)
	zig_src_configure
}

src_install() {
	zig_src_install
	# Not the only tetris.
	mv "${ED}/usr/bin/tetris" "${ED}/usr/bin/${PN}" || die
	einstalldocs
}
