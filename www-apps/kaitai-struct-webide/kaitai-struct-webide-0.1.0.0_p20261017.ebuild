# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )

inherit edo python-single-r1

MY_COMMIT="c72e3f331fb923d8593b023763fae74eb35d6c9f"
FORMATS_COMMIT="e6a75bb9f57df5cd4f6696c788f9d016192b6be3"

DESCRIPTION="Web editor and visualizer for Kaitai Struct .ksy files"
HOMEPAGE="https://ide.kaitai.io/ https://github.com/kaitai-io/kaitai_struct_webide"
SRC_URI="
	https://github.com/kaitai-io/kaitai_struct_webide/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/kaitai-io/kaitai_struct_formats/archive/${FORMATS_COMMIT}.tar.gz
		-> kaitai_struct_formats-${FORMATS_COMMIT}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-node_modules.tar.xz
"
S="${WORKDIR}/kaitai_struct_webide-${MY_COMMIT}"

LICENSE="GPL-3 Apache-2.0 BSD MIT"
SLOT="0"
KEYWORDS="~amd64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RDEPEND="${PYTHON_DEPS}"
BDEPEND="net-libs/nodejs"

src_prepare() {
	default
	rmdir formats || die
	mv "${WORKDIR}/kaitai_struct_formats-${FORMATS_COMMIT}" formats || die
	mv "${WORKDIR}/${P}/node_modules" . || die
}

src_compile() {
	edo node vendor_build.js
	# build.js stamps the commit from git, which is not available here.
	edo sh ./build
	sed -e "s/kaitaiIde.commitId = \"\";/kaitaiIde.commitId = \"${MY_COMMIT}\";/" \
		-i out/js/v1/app.js || die
}

src_install() {
	insinto "/usr/share/${PN}"
	doins -r out/.
	newbin - "${PN}" <<-EOF
	#!/bin/sh
	exec ${EPYTHON} -m http.server --bind 127.0.0.1 --directory "${EPREFIX}/usr/share/${PN}" "\${1:-8000}"
	EOF
	dodoc README.md
}

pkg_postinst() {
	elog "Run ${PN} [port] and open http://127.0.0.1:8000/ (or the port given)."
}
