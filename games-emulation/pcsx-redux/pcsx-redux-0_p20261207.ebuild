# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop toolchain-funcs xdg

DESCRIPTION="PlayStation emulator and debugger with an ImGui interface"
HOMEPAGE="https://pcsx-redux.consoledev.net/ https://github.com/grumpycoders/pcsx-redux"
# Commit 879b5809cd112cd0166b6786a47056d209b0b669 with the submodules that the
# build uses (SDL, curl, capstone come from the system; vixl is ARM64 only).
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-full.tar.xz"

# Bundled ImGui, ImPlot, zep, thorvg, ELFIO, Lua modules and Noto fonts.
LICENSE="GPL-2+ Apache-2.0 BSD MIT OFL-1.1 ZLIB"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-libs/capstone:=
	dev-libs/libfmt:=
	dev-libs/libuv:=
	dev-libs/md4c
	dev-libs/ucl
	media-libs/freetype:2
	media-libs/libsdl3
	media-video/ffmpeg:=
	net-libs/llhttp:=
	net-misc/curl
	virtual/opengl
	virtual/zlib:=
"
RDEPEND="${DEPEND}"
BDEPEND="
	media-gfx/imagemagick[png]
	virtual/pkgconfig
"

PATCHES=( "${FILESDIR}/${PN}-bundled-override.patch" )

src_prepare() {
	default
	# Respect CFLAGS.
	sed -i -e 's/^CPPFLAGS += -g$//' -e 's/^LDFLAGS += -g$//' \
		-e 's/^CPPFLAGS_Release += -O3$//' Makefile || die
	sed -i -e '/^X-KDE-RunOnDiscreteGpu=/d' resources/pcsx-redux.desktop || die
}

src_compile() {
	# Optional libraries are used when found; pin the choice: system md4c,
	# fmt, llhttp and ucl; bundled luv, uriparser and multipart.
	emake BUILD=Release CC="$(tc-getCC)" CXX="$(tc-getCXX)" AR="$(tc-getAR)" \
		LD="$(tc-getCXX)" \
		BUNDLED_PACKAGES="libluv liburiparser" BUNDLED_LIBRARIES="multipart" \
		pcsx-redux
}

src_install() {
	dobin pcsx-redux
	insinto /usr/share/pcsx-redux
	doins -r third_party/noto
	mv "${ED}"/usr/share/pcsx-redux/{noto,fonts} || die
	insinto /usr/share/pcsx-redux/i18n
	doins i18n/*.po
	insinto /usr/share/pcsx-redux/resources
	doins resources/*.{ico,lua}

	domenu resources/pcsx-redux.desktop
	magick "resources/pcsx-redux.ico[0]" -alpha on -background none "${T}/${PN}.png" || die
	newicon -s 256 "${T}/${PN}.png" "${PN}.png"
}
