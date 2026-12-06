# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Container image linter for security, helping build best-practice images"
HOMEPAGE="https://github.com/goodwithtech/dockle"
SRC_URI="https://github.com/goodwithtech/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

src_compile() {
	ego build -tags "exclude_graphdriver_btrfs exclude_graphdriver_devicemapper containers_image_openpgp" -o "${PN}" ./cmd/"${PN}"
}

src_install() {
	dobin "${PN}"
	einstalldocs
}
