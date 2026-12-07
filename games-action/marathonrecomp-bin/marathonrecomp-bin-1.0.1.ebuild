# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit xdg

APP_ID="io.github.sonicnext_dev.marathonrecomp"

DESCRIPTION="Static recompilation of Sonic the Hedgehog (2006) for Xbox 360 (game required)"
HOMEPAGE="https://github.com/sonicnext-dev/MarathonRecomp"
# Building needs the game's default.xex and archives at build time (the
# recompiler generates code from them) and a vcpkg tree; this is upstream's
# Linux release, shipped only as a Flatpak bundle.
SRC_URI="https://github.com/sonicnext-dev/MarathonRecomp/releases/download/v${PV}/MarathonRecomp-Flatpak-x86_64.zip -> ${P}.zip"
S="${WORKDIR}/checkout/files"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist mirror strip"

RDEPEND="
	dev-libs/glib:2
	x11-libs/gtk+:3
"
BDEPEND="
	app-arch/unzip
	dev-util/ostree
	sys-apps/flatpak
"

QA_PREBUILT="usr/bin/MarathonRecomp"

src_unpack() {
	default
	ostree init --repo="${WORKDIR}/repo" --mode=bare-user-only || die
	flatpak build-import-bundle --no-update-summary "${WORKDIR}/repo" \
		"${WORKDIR}/${APP_ID}.flatpak" || die
	ostree --repo="${WORKDIR}/repo" checkout --user-mode \
		"app/${APP_ID}/x86_64/master" "${WORKDIR}/checkout" || die
}

src_install() {
	dobin bin/MarathonRecomp
	sed -i -e 's|^Exec=/app/bin/|Exec=|' "share/applications/${APP_ID}.desktop" || die
	insinto /usr/share
	doins -r share/{applications,icons,metainfo}
}

pkg_postinst() {
	xdg_pkg_postinst
	elog "The installer asks for the game files from your own Xbox 360 copy on first"
	elog "start and installs them into ~/.local/share."
}
