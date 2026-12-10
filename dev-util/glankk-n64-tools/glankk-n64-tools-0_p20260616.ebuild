# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LUA_COMPAT=( lua5-4 )

inherit lua-single

MY_COMMIT="5d35e3aa505080250b4f3eec0edafb0d24365da8"

DESCRIPTION="Nintendo 64 tools: display list disassembler, resource compiler, ROM tools"
HOMEPAGE="https://github.com/glankk/n64"
SRC_URI="https://github.com/glankk/n64/archive/${MY_COMMIT}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/n64-${MY_COMMIT}"

# Upstream has no license: https://github.com/glankk/n64/issues/28
LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
REQUIRED_USE="${LUA_REQUIRED_USE}"

RDEPEND="${LUA_DEPS}
	dev-libs/libusb:1
	virtual/zlib:="
DEPEND="${RDEPEND}"

PATCHES=( "${FILESDIR}/${PN}-gs-copy-error-overlap.patch" )

src_configure() {
	# Only the host programs are built; the mips64 toolchain targets are never invoked.
	econf --without-toolchain
}

src_install() {
	emake DESTDIR="${D}" install
	einstalldocs
}
