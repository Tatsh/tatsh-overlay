# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DOTNET_PKG_COMPAT=10.0
NUGETS="
	packaging.targets@0.1.249
	system.configuration.configurationmanager@10.0.15
	system.diagnostics.eventlog@10.0.15
	system.diagnostics.performancecounter@10.0.15
	system.security.cryptography.protecteddata@10.0.15
"

inherit dotnet-pkg optfeature systemd

DESCRIPTION="HTTP proxy that lets old web browsers open modern websites"
HOMEPAGE="https://github.com/atauenis/webone"
SRC_URI="
	https://github.com/atauenis/webone/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	${NUGET_URIS}
"

LICENSE="WebOne"
SLOT="0"
KEYWORDS="~amd64"

DOTNET_PKG_PROJECTS=( "${S}/WebOne.csproj" )

src_prepare() {
	sed -i 's|^ExecStart=/usr/local/bin/webone|ExecStart=/usr/bin/webone|' webone.service || die
	dotnet-pkg_src_prepare
}

src_install() {
	dotnet-pkg_src_install

	insinto /etc
	doins webone.conf
	insinto /etc/webone.conf.d
	doins codepage.conf escargot.conf openssl_webone.cnf
	systemd_dounit webone.service
	insinto /etc/logrotate.d
	newins webone.logrotate webone
	dodoc README.md CONTRIBUTING.md
}

pkg_postinst() {
	optfeature "image conversion" media-gfx/imagemagick
	optfeature "video conversion" media-video/ffmpeg
	optfeature "online video playback" net-misc/yt-dlp
}
