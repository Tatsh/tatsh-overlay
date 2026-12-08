# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module systemd

MY_PV="${PV/_rc/-rc.}"
MY_PV="${MY_PV/_p/.}"

DESCRIPTION="Self-hosted identity provider compatible with the Auth0 APIs"
HOMEPAGE="https://github.com/occupysaas/zeroauthy"
# console/dist is committed upstream and embedded with go:embed.
SRC_URI="https://github.com/occupysaas/${PN}/archive/refs/tags/v${MY_PV}.tar.gz -> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz"
S="${WORKDIR}/${PN}-${MY_PV}"

LICENSE="Apache-2.0"
# vendored modules
LICENSE+=" BSD BSD-2 MIT MPL-2.0 public-domain"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	acct-group/zeroauthy
	acct-user/zeroauthy
"
BDEPEND=">=dev-lang/go-1.27.4"

# The Actions/custom-database Node.js sandbox resolves libraries through
# ld.so.conf (e.g. libstdc++ in the GCC directory) and skips 32-bit copies.
PATCHES=( "${FILESDIR}/${PN}-ld-so-conf-library-dirs.patch" )

src_unpack() {
	go-module_src_unpack
	mv "${WORKDIR}/${P}/vendor" "${S}/vendor" || die
}

src_compile() {
	ego build -o "${PN}" ./cmd/"${PN}"
	ego build -o "${PN}-store-memory" ./cmd/"${PN}"-store-memory
}

src_test() {
	# The SQLite store conformance suite alone outlasts the default 10m.
	# TestSealingInventory audits every Seal call in the tree, vendor/ included;
	# TestQRSVGDecodes needs ImageMagick allowed to read SVG.
	ego test -timeout 60m -skip 'TestSealingInventory|TestQRSVGDecodes' ./...
}

src_install() {
	dobin "${PN}" "${PN}-store-memory"
	dodoc -r docs CHANGELOG.md FEATURES.md README.md examples/zeroauthy.yaml

	keepdir /etc/"${PN}" /var/lib/"${PN}"
	fowners "${PN}:${PN}" /var/lib/"${PN}"
	fperms 0750 /etc/"${PN}" /var/lib/"${PN}"
	fowners "root:${PN}" /etc/"${PN}"

	newinitd "${FILESDIR}/${PN}.initd" "${PN}"
	systemd_dounit "${FILESDIR}/${PN}.service"
}

pkg_postinst() {
	if [[ -z ${REPLACING_VERSIONS} ]]; then
		elog "Copy ${EROOT}/usr/share/doc/${PF}/zeroauthy.yaml* to /etc/${PN}/zeroauthy.yaml"
		elog "and create the master key:"
		elog "  openssl rand -base64 32 > /etc/${PN}/master.key"
		elog "  chown root:${PN} /etc/${PN}/master.key && chmod 0640 /etc/${PN}/master.key"
		elog "SQLite suits one server: sqlite:///var/lib/${PN}/${PN}.db"
	fi
}
