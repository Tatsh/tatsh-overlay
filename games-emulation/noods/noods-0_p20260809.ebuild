# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

# Upstream publishes only a moving "release" tag; pin the commit it pointed to
# (dated 2026-08-09) so the distfile stays reproducible.
COMMIT="4cb1439c330248b26cdf5f8dbcfa4e5ac53dcda0"

DESCRIPTION="Fast and portable Nintendo DS emulator"
HOMEPAGE="https://github.com/Hydr8gon/NooDS"
SRC_URI="https://github.com/Hydr8gon/NooDS/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/NooDS-${COMMIT}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libglvnd
	media-libs/portaudio
	x11-libs/wxGTK:3.2-gtk3[opengl]
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_compile() {
	emake CXX="$(tc-getCXX)"
}

src_install() {
	emake DESTDIR="${ED}/usr" install
}
