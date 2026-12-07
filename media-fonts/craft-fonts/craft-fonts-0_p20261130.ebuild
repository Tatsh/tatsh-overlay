# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

COMMIT="16bbfc3d451fad51971ca3f2a28c1e69e279b67c"

DESCRIPTION="Fallback fonts embedded by the storytold Crafting Apps at build time"
HOMEPAGE="https://github.com/storytold/craft-fonts"
SRC_URI="https://github.com/storytold/craft-fonts/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${COMMIT}"

LICENSE="OFL-1.1"
SLOT="0"
KEYWORDS="~amd64"

src_install() {
	# The manifests list files relative to this directory, which the apps
	# read as CRAFT_FONTS_DIR.
	insinto "/usr/share/${PN}"
	doins -r fonts
	dodoc ATTRIBUTION.md README.md docs/integration.md
}
