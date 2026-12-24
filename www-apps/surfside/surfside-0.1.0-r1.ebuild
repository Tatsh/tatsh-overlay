# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1 pypi systemd tmpfiles

DESCRIPTION="API server for the surfside GitHub project health dashboard"
HOMEPAGE="https://tatsh.github.io/surfside/ https://github.com/Tatsh/surfside"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="postgres"

# Upstream minimums are its lock file floors. The test suite passes with these older versions.
# cryptography and pyyaml are held at the versions app-misc/homeassistant pins.
# The mysql extra needs aiomysql, which is not packaged.
RDEPEND="acct-group/surfside
	acct-user/surfside
	>=dev-python/aiosqlite-0.22.1[${PYTHON_USEDEP}]
	>=dev-python/alembic-1.20.1[${PYTHON_USEDEP}]
	>=dev-python/anthropic-0.116.0[${PYTHON_USEDEP}]
	>=dev-python/anyio-4.16.0[${PYTHON_USEDEP}]
	>=dev-python/bascom-0.2.0[${PYTHON_USEDEP}]
	>=dev-python/click-8.5.1[${PYTHON_USEDEP}]
	>=dev-python/cryptography-50.0.2[${PYTHON_USEDEP}]
	>=dev-python/fastapi-0.165.2[${PYTHON_USEDEP}]
	>=dev-python/greenlet-3.5.6[${PYTHON_USEDEP}]
	>=dev-python/keyring-25.7.0[${PYTHON_USEDEP}]
	>=dev-python/niquests-3.21.5[${PYTHON_USEDEP}]
	>=dev-python/niquests-cache-0.2.4[${PYTHON_USEDEP}]
	>=dev-python/platformdirs-4.14.9[${PYTHON_USEDEP}]
	>=dev-python/pyyaml-6.0.3[${PYTHON_USEDEP}]
	>=dev-python/sqlmodel-0.0.38[${PYTHON_USEDEP}]
	>=dev-python/sse-starlette-3.7.1[${PYTHON_USEDEP}]
	>=dev-python/tomlkit-0.15.3[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.16.0[${PYTHON_USEDEP}]
	>=dev-python/uvicorn-0.56.0[${PYTHON_USEDEP}]
	>=dev-python/webauthn-3.0.1[${PYTHON_USEDEP}]
	postgres? ( >=dev-python/asyncpg-0.32.0[${PYTHON_USEDEP}] )"
BDEPEND="test? (
	dev-python/httpx2[${PYTHON_USEDEP}]
	dev-python/niquests-mock[${PYTHON_USEDEP}]
)"

EPYTEST_DESELECT=(
	# Requests to api.github.com that are not mocked.
	tests/test_utils.py::TestGatherData
)

python_install_all() {
	distutils-r1_python_install_all
	doman man/surfside.1
	newinitd "${FILESDIR}/${PN}.initd" "${PN}"
	systemd_dounit "${FILESDIR}/${PN}.service"
	newtmpfiles "${FILESDIR}/${PN}.tmpfiles" "${PN}.conf"
	insinto /etc/surfside
	doins "${FILESDIR}/backend.conf" "${FILESDIR}/config.toml"
}

pkg_postinst() {
	# Makes config.toml readable by the surfside group. It holds secrets.
	tmpfiles_process "${PN}.conf"

	elog "With systemd, the chat endpoint can take its Anthropic API key from an encrypted credential:"
	elog "  systemd-ask-password -n 'Anthropic API key:' |"
	elog "    systemd-creds encrypt --name=surfside.anthropic-api-key - \\"
	elog "      /etc/credstore.encrypted/surfside.anthropic-api-key"
}

EPYTEST_PLUGINS=( pytest-{asyncio,mock} )
distutils_enable_tests pytest
