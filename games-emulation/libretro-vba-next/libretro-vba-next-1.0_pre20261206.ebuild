# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LIBRETRO_REPO_NAME="libretro/vba-next"
LIBRETRO_COMMIT_SHA="3368846492beb2632d8d6b013582abb3b720689e"
inherit libretro-core

DESCRIPTION="VBA Next libretro port (Game Boy Advance)"
HOMEPAGE="https://github.com/libretro/vba-next"
LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="games-emulation/libretro-info"
