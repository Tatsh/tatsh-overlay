# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit systemd toolchain-funcs

DESCRIPTION="KMS emulator for volume activation of Windows and Office"
HOMEPAGE="https://github.com/tfslabs/vlmcsd"
SRC_URI="https://github.com/tfslabs/vlmcsd/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="TheFlightSims-OSS"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="acct-group/vlmcsd
	acct-user/vlmcsd"

src_prepare() {
	default
	sed -e 's/ -g -Os / /' -i src/GNUmakefile || die
	# shellcheck disable=SC2016
	sed -e 's/ -j\$(MAX_THREADS)//' -i GNUmakefile || die
}

src_compile() {
	# SAFE_MODE drops upstream's -fno-stack-protector, -z norelro and forced -flto.
	emake \
		AR="$(tc-getAR)" \
		CC="$(tc-getCC)" \
		INI="${EPREFIX}/etc/${PN}.ini" \
		SAFE_MODE=1 \
		STRIP=0 \
		VERBOSE=1 \
		VLMCSD_VERSION="${PV}" \
		vlmcsd vlmcs
}

src_install() {
	dosbin "bin/${PN}"
	dobin bin/vlmcs
	doman man/vlmcs.1 "man/${PN}".{7,8} "man/${PN}.ini.5"
	insinto /etc
	doins "config/${PN}.ini"
	sed -e "s|@EPREFIX@|${EPREFIX}|g" "${FILESDIR}/${PN}.service" > "${T}/${PN}.service" || die
	systemd_dounit "${T}/${PN}.service"
	newinitd "${FILESDIR}/${PN}.initd" "${PN}"
	einstalldocs
}
