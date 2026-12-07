# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools systemd tmpfiles

DESCRIPTION="General purpose WebRTC server"
HOMEPAGE="https://janus.conf.meetecho.com/ https://github.com/meetecho/janus-gateway"
SRC_URI="https://github.com/meetecho/janus-gateway/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+data-channels +opus post-processing +rest +websockets"

DEPEND="
	dev-libs/glib:2
	dev-libs/jansson:=
	dev-libs/libconfig:=
	dev-libs/openssl:=
	net-libs/libnice
	net-libs/libsrtp:2=
	net-misc/curl
	data-channels? ( net-libs/usrsctp )
	opus? (
		media-libs/libogg
		media-libs/opus
	)
	post-processing? (
		media-libs/libogg
		media-video/ffmpeg:=
	)
	rest? ( net-libs/libmicrohttpd:= )
	websockets? ( net-libs/libwebsockets:= )
"
RDEPEND="
	${DEPEND}
	acct-group/janus
	acct-user/janus
"
BDEPEND="virtual/pkgconfig"

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	local myeconfargs=(
		--sysconfdir="${EPREFIX}/etc"
		--enable-libsrtp2
		# Each disabled here needs a library Gentoo lacks (sofia-sip) or
		# is a niche transport; the JavaScript modules need npm.
		--disable-docs
		--disable-mqtt
		--disable-mqtt-event-handler
		--disable-nanomsg
		--disable-nanomsg-event-handler
		--disable-plugin-duktape
		--disable-plugin-lua
		--disable-plugin-sip
		--disable-rabbitmq
		--disable-rabbitmq-event-handler
		--disable-systemd-sockets
		"$(use_enable data-channels)"
		"$(use_enable opus plugin-audiobridge)"
		"$(use_enable post-processing)"
		"$(use_enable rest)"
		"$(use_enable websockets)"
		"$(use_enable websockets websockets-event-handler)"
	)
	econf "${myeconfargs[@]}"
}

src_compile() {
	emake recordingsdir=/var/lib/janus/recordings
}

src_install() {
	# Only the *.jcfg.sample files: the live configs ("make configs") ship
	# default admin secrets.
	emake DESTDIR="${D}" recordingsdir=/var/lib/janus/recordings install
	find "${ED}" -name '*.la' -delete || die
	# The recordings directory is created by tmpfiles.
	if [[ -d ${ED}/var ]]; then
		rm -r "${ED:?}/var" || die
	fi

	systemd_dounit "${FILESDIR}/${PN}.service"
	newtmpfiles "${FILESDIR}/${PN}.tmpfiles" "${PN}.conf"
	dodoc CHANGELOG.md README.md
}

pkg_postinst() {
	tmpfiles_process "${PN}.conf"

	if [[ ! -e ${EROOT}/etc/janus/janus.jcfg ]]; then
		elog "Create the configuration from the samples before starting Janus:"
		elog "  cd ${EROOT}/etc/janus && for f in *.sample; do cp \"\${f}\" \"\${f%.sample}\"; done"
		elog "Change every admin_secret/secret (defaults are janusoverlord/adminpwd)"
		elog "and make the files readable only by root and the janus group."
	fi
}
