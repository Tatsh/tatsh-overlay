# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..15} )

inherit nodejs-mod python-single-r1

MY_COMMIT="a5f5bfab054b48425d20b477a509ccf7983e4574"

DESCRIPTION="Postgres EXPLAIN visualiser that runs in the browser"
HOMEPAGE="https://tatiyants.com/pev/ https://github.com/AlexTatiyants/pev"
SRC_URI="https://github.com/AlexTatiyants/pev/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-node_modules.tar.xz"
S="${WORKDIR}/${PN}-${MY_COMMIT}"

# Bundled into the build: highlight.js, lucide-react, React and the fonts.
LICENSE="BSD ISC MIT OFL-1.1"
SLOT="0"
KEYWORDS="~amd64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RDEPEND="
	${PYTHON_DEPS}
	x11-misc/xdg-utils
"

src_install() {
	insinto /usr/share/pev
	doins -r dist/.
	# The launcher serves the site with http.server.
	sed -e "s/python3 /${EPYTHON} /g" "${FILESDIR}/pev" > "${T}/pev" || die
	dobin "${T}/pev"
	einstalldocs
}
