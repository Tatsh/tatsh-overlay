# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

COMMIT="7856e5771b0ffdcb3e4cbd6f5622fc0d76acb363"

DESCRIPTION="PS2 ROM/IOPRP image manager"
HOMEPAGE="https://github.com/israpps/romman"
SRC_URI="https://github.com/israpps/${PN}/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

src_install() {
	dobin "${BUILD_DIR}/romman"
	einstalldocs
}
