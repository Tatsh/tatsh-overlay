# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Run a separate X server with the NVIDIA card on Optimus laptops"
HOMEPAGE="https://github.com/Witko/nvidia-xrun"
SRC_URI="https://github.com/Witko/${PN}/archive/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	x11-apps/xinit
	x11-base/xorg-server
"

src_install() {
	dobin "${PN}"

	insinto /etc/X11/xinit
	doins nvidia-xinitrc

	insinto /etc/X11
	doins nvidia-xorg.conf

	dodoc README.md
}
