# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

COMMIT="a47c57f4325656580517b601d8c5437812080725"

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
