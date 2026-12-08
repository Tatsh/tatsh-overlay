# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module systemd

COMMIT="6707d672b32540079f4946e13fbdd323ef841fa7"

DESCRIPTION="Self-hosted CRM aiming for Salesforce API compatibility"
HOMEPAGE="https://github.com/occupysaas/salescompel"
# The web UI is built from the snapshot's web/ sources with vite build.
SRC_URI="https://github.com/occupysaas/${PN}/archive/${COMMIT}.tar.gz -> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-web.tar.xz"
S="${WORKDIR}/${PN}-${COMMIT}"

LICENSE="Apache-2.0"
# vendored modules; bundled web UI (vue, pinia, vue-i18n, vue-router) and
# its Glacial Indifference font
LICENSE+=" BSD MIT OFL-1.1"
SLOT="0"
KEYWORDS="~amd64"
# The tests need a PostgreSQL 17 cluster with the salescompel_* roles and
# separate records/identity logins.
RESTRICT="test"

RDEPEND="
	acct-group/salescompel
	acct-user/salescompel
"
BDEPEND=">=dev-lang/go-1.25.0"

src_unpack() {
	go-module_src_unpack
	mv "${WORKDIR}/${P}/vendor" "${S}/vendor" || die
	mv "${WORKDIR}/${P}/web/dist" "${S}/web/dist" || die
}

src_compile() {
	ego build -o "${PN}" ./cmd/"${PN}"
}

src_install() {
	dobin "${PN}"
	insinto /usr/share/"${PN}"
	doins -r web/dist
	mv "${ED}"/usr/share/"${PN}"/{dist,web} || die
	dodoc README.md

	insinto /etc/"${PN}"
	insopts -m0640
	doins "${FILESDIR}/${PN}.env"
	fowners "root:${PN}" /etc/"${PN}"/"${PN}".env

	newinitd "${FILESDIR}/${PN}.initd" "${PN}"
	newinitd "${FILESDIR}/${PN}-metadata-worker.initd" "${PN}-metadata-worker"
	systemd_dounit "${FILESDIR}/${PN}.service" "${FILESDIR}/${PN}-metadata-worker.service"
}

pkg_postinst() {
	if [[ -z ${REPLACING_VERSIONS} ]]; then
		elog "SalesCompel is tested against PostgreSQL 17; on PostgreSQL 18 and later"
		elog "migration 1 refuses the database (NOT NULL constraints appear in its"
		elog "catalog snapshot). Create the roles and grants from"
		elog "https://github.com/occupysaas/salescompel/blob/main/docs/compat/plan-27-dynamic-schema.md#operator-setup-and-upgrade"
		elog "then set the URLs in /etc/${PN}/${PN}.env and run"
		elog "  (set -a; . /etc/${PN}/${PN}.env; ${PN} migrate up)"
		elog "Start ${PN}-metadata-worker beside ${PN}; non-loopback listeners need"
		elog "--addr, --tls-cert and --tls-key (SALESCOMPEL_ARGS in OpenRC)."
	fi
}
