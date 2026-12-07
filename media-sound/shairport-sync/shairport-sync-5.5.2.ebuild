# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools systemd

DESCRIPTION="AirPlay and AirPlay 2 audio player"
HOMEPAGE="https://github.com/mikebrady/shairport-sync"
SRC_URI="https://github.com/mikebrady/shairport-sync/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

# Bundled ALAC decoder is BSD.
LICENSE="MIT BSD"
SLOT="0"
KEYWORDS="~amd64"
IUSE="airplay2 +alsa jack mpris mqtt pipewire pulseaudio +soxr"
REQUIRED_USE="|| ( alsa jack pipewire pulseaudio )"

DEPEND="
	dev-libs/libconfig:=
	dev-libs/openssl:=
	dev-libs/popt
	net-dns/avahi[dbus]
	airplay2? (
		app-pda/libplist:=
		dev-libs/libgcrypt:=
		dev-libs/libsodium:=
		media-video/ffmpeg:=
		sys-apps/util-linux
	)
	alsa? ( media-libs/alsa-lib )
	jack? ( virtual/jack )
	mpris? ( dev-libs/glib:2 )
	mqtt? ( app-misc/mosquitto )
	pipewire? ( media-video/pipewire:= )
	pulseaudio? ( media-libs/libpulse )
	soxr? ( media-libs/soxr )
"
RDEPEND="
	${DEPEND}
	acct-group/shairport-sync
	acct-user/shairport-sync
	airplay2? ( net-misc/nqptp )
"
BDEPEND="
	virtual/pkgconfig
	airplay2? (
		app-pda/libplist
		dev-util/xxd
	)
	mpris? ( dev-util/gdbus-codegen )
"

PATCHES=( "${FILESDIR}/${PN}-create-user-group.patch" )

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	local myeconfargs=(
		--sysconfdir="${EPREFIX}/etc"
		--with-avahi
		--with-metadata
		--with-ssl=openssl
		--with-systemd-startup
		--with-systemdsystemunitdir="$(systemd_get_systemunitdir)"
		# Users and groups come from acct-user/acct-group.
		--without-create-user-group
		"$(use_with airplay2 airplay-2)"
		"$(use_with alsa)"
		"$(use_with jack)"
		"$(use_with mpris dbus-interface)"
		"$(use_with mpris mpris-interface)"
		"$(use_with mqtt mqtt-client)"
		"$(use_with pipewire)"
		"$(use_with pulseaudio)"
		"$(use_with soxr)"
	)
	econf "${myeconfargs[@]}"
}

src_install() {
	default
	dodoc README.md RELEASENOTES.md
	use airplay2 && dodoc AIRPLAY2.md
}
