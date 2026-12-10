# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..15} )

inherit cmake desktop python-any-r1

ROM="${PN}-usa-rom.nes"

DESCRIPTION="Native PC port of Contra (NES) via static recompilation, with 240 Hz motion"
HOMEPAGE="https://github.com/gabbycat4/ContraRecomp"
SRC_URI="fetch+https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-full.tar.xz
	${ROM}"

# The recompiled binary embeds code translated from the user's ROM.
LICENSE="PolyForm-Noncommercial-1.0.0 all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist fetch mirror"

RDEPEND="media-libs/freetype
	media-libs/harfbuzz:=
	media-libs/libglvnd
	media-libs/libsdl2[joystick,opengl,sound,video]"
DEPEND="${RDEPEND}"
BDEPEND="${PYTHON_DEPS}"

pkg_nofetch() {
	einfo "${PN} recompiles the game from your own dump of Contra (USA) at build time."
	einfo "Copy the No-Intro/GoodNES verified dump (\"Contra (U) [!].nes\", 131088 bytes) to:"
	einfo "  <DISTDIR>/${ROM}"
	einfo "(\`portageq distdir\` prints DISTDIR.) The Manifest pins its checksum, so any other"
	einfo "revision, hack or bad dump is rejected."
}

src_unpack() {
	unpack "${P}-full.tar.xz"
}

src_configure() {
	local mycmakeargs=(
		-DCONTRA_ROM="${DISTDIR}/${ROM}"
		-DPython3_EXECUTABLE="${PYTHON}"
	)
	cmake_src_configure
}

src_install() {
	exeinto "/usr/libexec/${PN}"
	doexe "${BUILD_DIR}/${PN}"
	insinto "/usr/share/${PN}"
	doins -r "${BUILD_DIR}/assets"
	newins "${DISTDIR}/${ROM}" contra.nes

	# The game keeps config, saves, mods and rom.cfg beside its executable, resolved through
	# /proc/self/exe, so a symlink cannot redirect them. Run a per-user copy instead.
	newbin - "${PN}" <<-EOF
	#!/bin/sh
	d="\${XDG_DATA_HOME:-\${HOME}/.local/share}/${PN}"
	mkdir -p "\${d}" || exit 1
	if ! cmp -s "${EPREFIX}/usr/libexec/${PN}/${PN}" "\${d}/${PN}"; then
	  cp -f "${EPREFIX}/usr/libexec/${PN}/${PN}" "\${d}/${PN}" || exit 1
	fi
	ln -sfn "${EPREFIX}/usr/share/${PN}/assets" "\${d}/assets" || exit 1
	[ -e "\${d}/rom.cfg" ] || echo "${EPREFIX}/usr/share/${PN}/contra.nes" > "\${d}/rom.cfg"
	exec "\${d}/${PN}" "\$@"
	EOF

	domenu "packaging/linux/${PN}.desktop"
	doicon "packaging/linux/${PN}.png"
	dodoc NOTICE README.md
}

pkg_postinst() {
	ewarn "LEGAL NOTICE: ${PN} contains code recompiled from your copy of Contra (USA). It is"
	ewarn "for private, personal use only. Do NOT distribute the compiled binary (or binary"
	ewarn "packages of it) and do NOT use it for any commercial purpose. Doing so may expose you"
	ewarn "to legal liability with Konami, the copyright holder of Contra. The port itself is"
	ewarn "licensed for non-commercial use only (PolyForm Noncommercial 1.0.0)."
	elog
	elog "Settings, saves and mods are kept in ~/.local/share/${PN}/ (or \$XDG_DATA_HOME/${PN}/)."
}
