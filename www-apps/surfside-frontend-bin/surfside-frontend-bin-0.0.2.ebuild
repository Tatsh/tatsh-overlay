# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit systemd tmpfiles

MY_PN="surfside"
DESCRIPTION="Web frontend for the surfside GitHub project health dashboard"
HOMEPAGE="https://tatsh.github.io/surfside/ https://github.com/Tatsh/surfside"
# The npm package is the Next.js standalone build.
SRC_URI="https://registry.npmjs.org/${MY_PN}/-/${MY_PN}-${PV}.tgz -> ${P}.tgz"
S="${WORKDIR}/package"

LICENSE="MIT"
# Bundled Node.js modules.
LICENSE+=" Apache-2.0 BlueOak-1.0.0 BSD ISC"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="acct-group/surfside
	acct-user/surfside
	>=net-libs/nodejs-20.9.0"

src_install() {
	local app
	app="/usr/$(get_libdir)/${PN}"

	insinto "${app}"
	doins -r bin .next package.json
	fperms +x "${app}/bin/surfside-frontend.mjs"
	dosym -r "${app}/bin/surfside-frontend.mjs" /usr/bin/surfside-frontend
	# Next.js writes rendered pages here at runtime.
	dosym -r "/var/cache/${PN}" "${app}/.next/standalone/.next/server/route-cache"

	newinitd "${FILESDIR}/${PN}.initd" "${PN}"
	systemd_dounit "${FILESDIR}/${PN}.service"
	newtmpfiles "${FILESDIR}/${PN}.tmpfiles" "${PN}.conf"
	insinto /etc/surfside
	doins "${FILESDIR}/frontend.conf"
	einstalldocs
}

pkg_postinst() {
	tmpfiles_process "${PN}.conf"
	elog "Requests to /api/ must reach surfside-backend (www-apps/surfside). Put a reverse proxy in"
	elog "front of both servers that sends /api/ to the backend and everything else here."
}
