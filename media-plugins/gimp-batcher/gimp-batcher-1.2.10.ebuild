# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

MY_PN="${PN#gimp-}"

DESCRIPTION="Batch image processing and layer export plug-in for GIMP 3"
HOMEPAGE="https://kamilburda.github.io/batcher/ https://github.com/kamilburda/batcher"
SRC_URI="https://github.com/kamilburda/${MY_PN}/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_PN}-${PV}"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="media-gfx/gimp:0/3"
BDEPEND="sys-devel/gettext"

src_compile() {
	local po
	for po in "${MY_PN}"/locale/*/LC_MESSAGES/"${MY_PN}".po; do
		msgfmt -o "${po%.po}.mo" "${po}" || die
	done
}

src_install() {
	# Development tools and tests that run inside GIMP.
	local plugin="${S}/${MY_PN}"
	rm -r "${plugin:?}/dev" "${plugin}/src/tests" "${plugin}"/locale/*.{pot,sh} \
		"${plugin}"/locale/*/LC_MESSAGES/*.po || die

	local dir
	dir="/usr/$(get_libdir)/gimp/3.0/plug-ins/${MY_PN}"
	insinto "${dir}"
	doins -r "${MY_PN}"/.
	fperms 0755 "${dir}/${MY_PN}.py"
	dodoc CHANGELOG.md README.md
}
