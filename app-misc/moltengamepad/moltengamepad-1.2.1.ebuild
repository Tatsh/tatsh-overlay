# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

MY_PN="MoltenGamepad"

DESCRIPTION="Daemon that translates game controller input into virtual gamepads"
HOMEPAGE="https://github.com/jgeumlek/MoltenGamepad"
SRC_URI="https://github.com/jgeumlek/MoltenGamepad/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_PN}-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="virtual/libudev:="
RDEPEND="${DEPEND}"
BDEPEND="dev-go/go-md2man"

PATCHES=( "${FILESDIR}/${PN}-missing-includes.patch" )

src_prepare() {
	default
	sed -i -e 's/ -O2$//' Makefile || die
}

src_compile() {
	# The event name tables are generated from the kernel headers. The
	# Makefile globs its sources at parse time, so this is a separate run.
	emake INPUT_HEADER="${ESYSROOT}/usr/include/linux/input-event-codes.h" eventlists
	# The Steam Controller plugin needs libscraw, which is not packaged.
	emake CXX="$(tc-getCXX)" MG_BUILT_INS="wiimote joycon" \
		moltengamepad documentation/moltengamepad.1
}

src_install() {
	dobin moltengamepad
	doman documentation/moltengamepad.1
	dodoc README.md CHANGELOG
	local f
	for f in documentation/*.md; do
		# manpage-*.md and the concatenated *.1.md only build the man page.
		[[ ${f} == */manpage-* || ${f} == *.1.md ]] || dodoc "${f}"
	done
	# The system-wide setup hides physical gamepads from every user, so its
	# udev rules, unit and tmpfiles entry are left for the administrator.
	docinto systemuser
	dodoc installation/systemuser/*
}
