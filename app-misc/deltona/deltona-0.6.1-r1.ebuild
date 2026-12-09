# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )

PYPI_VERIFY_REPO="https://github.com/Tatsh/deltona"

inherit distutils-r1 pypi

DESCRIPTION="A lot of uncategorised utilities"
HOMEPAGE="https://github.com/Tatsh/deltona"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="admin chrome desktop git media string wine www"

RDEPEND="
	>=dev-python/anyio-4.16.0[${PYTHON_USEDEP}]
	>=dev-python/async-lru-2.4.0[${PYTHON_USEDEP}]
	>=dev-python/bascom-0.2.0[${PYTHON_USEDEP}]
	>=dev-python/binaryornot-0.6.0[${PYTHON_USEDEP}]
	>=dev-python/click-8.5.1[${PYTHON_USEDEP}]
	>=dev-python/niquests-3.21.3[${PYTHON_USEDEP}]
	>=dev-python/pathspec-1.1.1[${PYTHON_USEDEP}]
	>=dev-python/rich-15.0.0[${PYTHON_USEDEP}]
	>=dev-python/tomlkit-0.15.3[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.16.0[${PYTHON_USEDEP}]
	admin? (
		>=dev-python/keyring-25.7.0[${PYTHON_USEDEP}]
		>=dev-python/paramiko-5.1.0[${PYTHON_USEDEP}]
		>=dev-python/platformdirs-4.14.8[${PYTHON_USEDEP}]
		>=dev-python/watchdog-7.1.1[${PYTHON_USEDEP}]
	)
	chrome? (
		>=dev-python/cryptography-50.0.2[${PYTHON_USEDEP}]
		>=dev-python/keyring-25.7.0[${PYTHON_USEDEP}]
		>=dev-python/platformdirs-4.14.8[${PYTHON_USEDEP}]
	)
	desktop? (
		>=dev-python/pydbus-0.6.0[${PYTHON_USEDEP}]
		>=dev-python/pygobject-3.58.1:3[${PYTHON_USEDEP}]
		>=dev-python/pyperclip-1.11.0[${PYTHON_USEDEP}]
	)
	git? (
		>=dev-python/gidgethub-6.0.1[${PYTHON_USEDEP}]
		>=dev-python/gitpython-3.2.1[${PYTHON_USEDEP}]
		>=dev-python/keyring-25.7.0[${PYTHON_USEDEP}]
		>=dev-python/platformdirs-4.14.8[${PYTHON_USEDEP}]
	)
	media? (
		>=dev-python/keyring-25.7.0[${PYTHON_USEDEP}]
		>=dev-python/platformdirs-4.14.8[${PYTHON_USEDEP}]
		>=dev-python/send2trash-2.2.0[${PYTHON_USEDEP}]
		>=media-libs/mutagen-1.48.1[${PYTHON_USEDEP}]
	)
	string? (
		>=dev-python/pyyaml-6.0.4[${PYTHON_USEDEP}]
		>=dev-python/unidecode-1.4.0[${PYTHON_USEDEP}]
		>=net-misc/yt-dlp-2026.11.23[${PYTHON_USEDEP}]
	)
	wine? (
		>=dev-python/pexpect-4.9.0[${PYTHON_USEDEP}]
		>=dev-python/platformdirs-4.14.8[${PYTHON_USEDEP}]
		>=dev-python/psutil-7.2.2[${PYTHON_USEDEP}]
		>=dev-python/python-xz-0.7.0[${PYTHON_USEDEP}]
	)
	www? (
		>=dev-python/beautifulsoup4-4.15.0[${PYTHON_USEDEP}]
		>=dev-python/html5lib-1.1[${PYTHON_USEDEP}]
		>=dev-python/keyring-25.7.0[${PYTHON_USEDEP}]
		>=dev-python/pillow-13.0.0[${PYTHON_USEDEP}]
	)
"
BDEPEND="
	test? (
		${RDEPEND}
		>=dev-python/mock-5.2.0[${PYTHON_USEDEP}]
		>=dev-python/pytest-asyncio-1.5.0[${PYTHON_USEDEP}]
		>=dev-python/pytest-mock-3.17.0[${PYTHON_USEDEP}]
	)
"

EPYTEST_PLUGINS=( pytest-asyncio pytest-mock )
distutils_enable_tests pytest

src_install() {
	distutils-r1_src_install
	rm "${D}/usr/bin/slugify" "${D}/usr/lib/python-exec/python"*/slugify || die
	doman "man/${PN}.1"
}
