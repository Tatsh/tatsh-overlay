# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop pax-utils unpacker xdg

DESCRIPTION="Local AI voice studio: cloning, speech, dubbing, transcription and audiobooks"
HOMEPAGE="https://voicestudio.sh/ https://github.com/debpalash/VoiceStudio"
SRC_URI="https://github.com/debpalash/VoiceStudio/releases/download/v${PV}/VoiceStudio-${PV}-linux-x64.deb"
S="${WORKDIR}"

LICENSE="AGPL-3 Apache-2.0 BSD MIT"
SLOT="0"
KEYWORDS="-* ~amd64"
IUSE="suid"
RESTRICT="strip"

RDEPEND="app-accessibility/at-spi2-core:2
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/mesa
	net-print/cups
	sys-apps/dbus
	sys-devel/gcc:*[openmp]
	virtual/udev
	virtual/zlib
	x11-libs/cairo
	x11-libs/gtk+:3
	x11-libs/libX11
	x11-libs/libXcomposite
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXrandr
	x11-libs/libXScrnSaver
	x11-libs/libXtst
	x11-libs/libnotify
	x11-libs/libxcb
	x11-libs/libxkbcommon
	x11-libs/pango
	x11-misc/xdg-utils"
BDEPEND="dev-util/patchelf"

QA_PREBUILT="opt/VoiceStudio/*"

src_prepare() {
	default
	local f
	# Upstream links the GGUF runtime with a RUNPATH into its build directory in /tmp.
	for f in opt/VoiceStudio/resources/bin/{*.so*,*-linux-x86_64}; do
		# shellcheck disable=SC2016
		patchelf --set-rpath '$ORIGIN' "${f}" || die
	done
	rm -r usr/share/doc opt/VoiceStudio/resources/apparmor-profile || die
	sed -i -e 's|^Exec=.*|Exec=voicestudio %U|' \
		-e 's|^Categories=.*|Categories=AudioVideo;Audio;|' \
		usr/share/applications/VoiceStudio.desktop || die
}

src_install() {
	dodir /opt
	cp -a opt/VoiceStudio "${ED}/opt/" || die
	if use suid; then
		fperms 4755 /opt/VoiceStudio/chrome-sandbox
	fi
	pax-mark -m "${ED}/opt/VoiceStudio/voicestudio-desktop"

	# Updates come from Portage, not the in-app updater.
	newbin - voicestudio <<-EOF
	#!/bin/sh
	export VOICESTUDIO_DISABLE_UPDATER=1
	exec "${EPREFIX}/opt/VoiceStudio/voicestudio" "\$@"
	EOF

	domenu usr/share/applications/VoiceStudio.desktop
	doicon -s 512 usr/share/icons/hicolor/512x512/apps/voicestudio.png
}
