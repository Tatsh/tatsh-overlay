# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{13..14} )

inherit python-single-r1 systemd

COMMIT="827ebe38da9822a10e89946551e377330a9de35e"
DB_DATE="20260622"

DESCRIPTION="Web app matching command-line arguments to their man page help text"
HOMEPAGE="https://explainshell.com/ https://github.com/idank/explainshell"
# Upstream's processed man page database (61k pages), from its rolling
# db-latest release
SRC_URI="https://github.com/idank/${PN}/archive/${COMMIT}.tar.gz -> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${PN}-db-${DB_DATE}.db.zst"
S="${WORKDIR}/${PN}-${COMMIT}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"
RESTRICT="!test? ( test )"

# shellcheck disable=SC2016
RDEPEND="
	${PYTHON_DEPS}
	acct-group/explainshell
	acct-user/explainshell
	$(python_gen_cond_dep '
		>=dev-python/bashlex-0.18[${PYTHON_USEDEP}]
		>=dev-python/cachetools-5.0[${PYTHON_USEDEP}]
		>=dev-python/cmarkgfm-2025.10.22[${PYTHON_USEDEP}]
		>=dev-python/flask-3.1.3[${PYTHON_USEDEP}]
		>=dev-python/humanize-4.0[${PYTHON_USEDEP}]
		>=dev-python/pydantic-2.0[${PYTHON_USEDEP}]
		www-servers/gunicorn[${PYTHON_USEDEP}]
	')
"
# shellcheck disable=SC2016
BDEPEND="
	app-arch/zstd
	test? (
		${RDEPEND}
		$(python_gen_cond_dep 'dev-python/pytest[${PYTHON_USEDEP}]')
	)
"

src_unpack() {
	unpack "${P}.tar.gz"
}

src_compile() {
	:
}

src_test() {
	# e2e and evals drive a browser and LLMs; the LLM provider tests need
	# their SDKs (openai, google-genai).
	epytest tests --ignore tests/e2e --ignore tests/evals --ignore tests/extraction/llm
}

src_install() {
	python_domodule explainshell
	python_optimize

	insinto /usr/share/"${PN}"
	# zstd ignores symlinked inputs (DISTDIR holds symlinks); read stdin.
	zstd -dc < "${DISTDIR}/${PN}-db-${DB_DATE}.db.zst" > "${ED}/usr/share/${PN}/${PN}.db" || die

	newinitd "${FILESDIR}/${PN}.initd" "${PN}"
	systemd_dounit "${FILESDIR}/${PN}.service"
	dodoc README.md
}

pkg_postinst() {
	elog "The ${PN} service listens on 127.0.0.1:5000 (EXPLAINSHELL_BIND in OpenRC);"
	elog "put a reverse proxy in front of it to serve it to others."
}
