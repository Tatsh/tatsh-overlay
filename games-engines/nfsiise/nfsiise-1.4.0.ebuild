# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="Need For Speed II SE wrapper using SDL2 and OpenGL"
HOMEPAGE="https://github.com/zaps166/NFSIISE"
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-full.tar.xz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# The wrapper is 32-bit x86 only (hand-written 32-bit assembly, custom entry
# point), so it needs 32-bit SDL2 and OpenGL even on amd64.
RDEPEND="
	media-libs/libglvnd[abi_x86_32]
	media-libs/libsdl2[abi_x86_32]
"
DEPEND="${RDEPEND}"
BDEPEND="dev-lang/yasm"

src_compile() {
	cd src || die
	yasm -f elf32 Asm/NFS2SE.asm -o NFS2SE.Elf32.o || die
	# Custom entry point "start" with no start files; 32-bit only.
	# shellcheck disable=SC2086
	$(tc-getCC) -m32 -std=gnu89 ${CFLAGS} -DSTACK_REALIGN -no-pie -nostartfiles \
		-o nfs2se NFS2SE.Elf32.o ./*.c ${LDFLAGS} -lSDL2 -lGL -Wl,-estart || die
}

src_install() {
	dobin src/nfs2se
	dodoc README.md
}
