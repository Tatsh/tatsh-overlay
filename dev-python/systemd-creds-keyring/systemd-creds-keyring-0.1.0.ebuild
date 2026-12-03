# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )

PYPI_VERIFY_REPO="https://github.com/Tatsh/keyrings-systemd-creds"

inherit distutils-r1 pypi

DESCRIPTION="Keyring backend for systemd service credentials"
HOMEPAGE="https://tatsh.github.io/keyrings-systemd-creds/ https://github.com/Tatsh/keyrings-systemd-creds https://pypi.org/project/keyrings-systemd-creds/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=">=dev-python/jaraco-classes-3.4.0[${PYTHON_USEDEP}]
	>=dev-python/keyring-25.7.0[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.16.0[${PYTHON_USEDEP}]
	sys-apps/systemd"
BDEPEND="test? ( dev-python/mock[${PYTHON_USEDEP}] )"

EPYTEST_PLUGINS=( pytest-mock )
distutils_enable_tests pytest
