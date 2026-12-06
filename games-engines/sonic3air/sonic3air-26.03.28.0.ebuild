# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

MY_TAG="v${PV}-stable"

inherit cmake

DESCRIPTION="Sonic 3 & Knuckles remaster powered by the Oxygen engine"
HOMEPAGE="https://github.com/Eukaryot/sonic3air"
SRC_URI="https://github.com/Eukaryot/sonic3air/archive/refs/tags/${MY_TAG}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${PV}-stable"
CMAKE_USE_DIR="${S}/Oxygen/sonic3air/build/_cmake"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

# SDL2, zlib, ogg/vorbis, minizip and ImGui are bundled under framework/ and
# built in-tree; only OpenGL and curl are taken from the system.
DEPEND="
	media-libs/glu
	media-libs/libglvnd
	net-misc/curl
"
RDEPEND="${DEPEND}"

src_configure() {
	# USE_DISCORD links a prebuilt proprietary discord_game_sdk blob shipped
	# in the tree; disable it. ImGui (bundled) stays on for dev mode.
	local mycmakeargs=(
		-DUSE_DISCORD=OFF
	)
	cmake_src_configure
}

src_install() {
	# Upstream has no install() rule and loads its data/ directory relative to
	# the executable at runtime (see ___internal/mastering/setup_linux.sh), so
	# install the binary and its data together and launch via a wrapper that
	# runs from that directory. The binary is emitted at ${S}/sonic3air/.
	insinto "/usr/share/${PN}"
	newins "${S}/sonic3air/sonic3air_linux" sonic3air_linux
	fperms +x "/usr/share/${PN}/sonic3air_linux"
	doins -r "${S}/Oxygen/sonic3air/data"
	einstalldocs

	cat > "${T}/${PN}" <<-EOF || die
		#!/bin/sh
		cd "${EPREFIX}/usr/share/${PN}" || exit 1
		exec ./sonic3air_linux "\$@"
	EOF
	dobin "${T}/${PN}"
}

pkg_postinst() {
	elog "Sonic 3 A.I.R. needs a Sonic 3 & Knuckles ROM. On first launch it will"
	elog "prompt for the ROM; user data and saves are stored under the XDG data"
	elog "directory (\$HOME/.local/share/Sonic3AIR)."
}
