# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LIBRETRO_REPO_NAME="libretro/FreeIntv"
LIBRETRO_COMMIT_SHA="23fdc03330c31dc7c866ef216a74baf25e4095e5"
inherit libretro-core

DESCRIPTION="FreeIntv libretro port (Mattel Intellivision)"
HOMEPAGE="https://github.com/libretro/FreeIntv"
LICENSE="GPL-2+"
SLOT="0"
KEYWORDS="~amd64 ~x86"

RDEPEND="games-emulation/libretro-info"
