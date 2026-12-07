# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_NAME="ghidra_whitestar_loader"

inherit ghidra-extension

MY_TAG="Ghidra_12.2_build"

DESCRIPTION="Ghidra loader for Sega/Stern Whitestar pinball CPU ROMs"
HOMEPAGE="https://github.com/c0rner/ghidra_whitestar_loader"
SRC_URI="https://github.com/c0rner/${GHIDRA_EXT_NAME}/archive/refs/tags/${MY_TAG}.tar.gz
	-> ${P}.gh.tar.gz"
S="${WORKDIR}/${GHIDRA_EXT_NAME}-${MY_TAG}"

# Upstream publishes no licence.
LICENSE="all-rights-reserved"
KEYWORDS="~amd64"
RESTRICT="bindist mirror"

# Upstream left the unmodified Ghidra module templates in: a "My Analyzer" that is
# enabled for every program, a no-op "My Exporter" that no longer builds against
# Ghidra 12.2, a filesystem and a plugin. Only the loader is real.
PATCHES=( "${FILESDIR}/${PN}-remove-templates.patch" )
