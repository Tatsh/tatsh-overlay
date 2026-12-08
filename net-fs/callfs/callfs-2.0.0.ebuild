# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module systemd

DESCRIPTION="REST API filesystem over local disks, S3 and peer nodes, with a web console"
HOMEPAGE="https://github.com/ebogdum/callfs"
# The web console is built from the tagged web/ sources with npm ci && vite build.
SRC_URI="https://github.com/ebogdum/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-web.tar.xz"

LICENSE="MIT"
# vendored modules
LICENSE+=" Apache-2.0 BSD BSD-2 MPL-2.0"
# bundled web console: fonts, icons, UI libraries
LICENSE+=" ISC OFL-1.1"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	acct-group/callfs
	acct-user/callfs
"
BDEPEND=">=dev-lang/go-1.26.0"

src_compile() {
	local m=github.com/ebogdum/callfs/v2/internal/buildinfo
	ego build -tags ui -ldflags "-X ${m}.Version=${PV} -X ${m}.Date=1970-01-01T00:00:00Z" \
		-o "${PN}" ./cmd
}

src_test() {
	ego test ./...
}

src_install() {
	dobin "${PN}"
	# Ships placeholder secrets, so it is not installed as the live config.
	dodoc config.yaml.example
	einstalldocs

	keepdir /etc/"${PN}"
	keepdir /var/lib/"${PN}"
	fowners "${PN}:${PN}" /var/lib/"${PN}"
	fperms 0750 /var/lib/"${PN}"

	newinitd "${FILESDIR}/${PN}.initd" "${PN}"
	systemd_dounit "${FILESDIR}/${PN}.service"
}

pkg_postinst() {
	if [[ -z ${REPLACING_VERSIONS} ]]; then
		elog "Create /etc/${PN}/config.yaml from"
		elog "${EROOT}/usr/share/doc/${PF}/config.yaml.example* and replace every secret."
		elog "The service runs as ${PN} in /var/lib/${PN}; set backend.localfs_root_path"
		elog "and metadata_store.sqlite_path below it (or use PostgreSQL/Redis)."
		elog "A single node also needs instance_discovery.instance_id and dlm.type: local."
	fi
}
