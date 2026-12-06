# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LIBRETRO_REPO_NAME="libretro/snes9x2010"
LIBRETRO_COMMIT_SHA="82904a95e9bab2c3e63395e4b9ece8fdca8b785d"
inherit libretro-core

DESCRIPTION="Snes9x 2010 libretro port (Super Nintendo Entertainment System)"
HOMEPAGE="https://github.com/libretro/snes9x2010"
LICENSE="Snes9x"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="games-emulation/libretro-info"
