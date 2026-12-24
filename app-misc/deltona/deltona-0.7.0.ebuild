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
IUSE="+admin +chrome +desktop +git +media +string +wine +www"
# The tests import every optional package.
REQUIRED_USE="test? ( admin chrome desktop git media string wine www )"

# cryptography and pyyaml are held below upstream's minimums at the versions
# app-misc/homeassistant pins.
RDEPEND="
	>=dev-python/anyio-4.16.0[${PYTHON_USEDEP}]
	>=dev-python/async-lru-2.5.0[${PYTHON_USEDEP}]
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
		>=dev-python/platformdirs-4.14.10[${PYTHON_USEDEP}]
		>=dev-python/watchdog-7.1.1[${PYTHON_USEDEP}]
	)
	chrome? (
		>=dev-python/cryptography-50.0.2[${PYTHON_USEDEP}]
		>=dev-python/keyring-25.7.0[${PYTHON_USEDEP}]
		>=dev-python/platformdirs-4.14.10[${PYTHON_USEDEP}]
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
		>=dev-python/platformdirs-4.14.10[${PYTHON_USEDEP}]
	)
	media? (
		>=dev-python/keyring-25.7.0[${PYTHON_USEDEP}]
		>=dev-python/platformdirs-4.14.10[${PYTHON_USEDEP}]
		>=dev-python/send2trash-2.2.0[${PYTHON_USEDEP}]
		>=media-libs/mutagen-1.48.1[${PYTHON_USEDEP}]
	)
	string? (
		>=dev-python/pyyaml-6.0.3[${PYTHON_USEDEP}]
		>=dev-python/unidecode-1.4.0[${PYTHON_USEDEP}]
		>=net-misc/yt-dlp-2026.12.06[${PYTHON_USEDEP}]
	)
	wine? (
		>=dev-python/pexpect-4.9.0[${PYTHON_USEDEP}]
		>=dev-python/platformdirs-4.14.10[${PYTHON_USEDEP}]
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

src_install() {
	distutils-r1_src_install
	rm "${ED}/usr/bin/slugify" "${ED}/usr/lib/python-exec/python"*/slugify || die
	doman "man/${PN}.1"

	# The optional packages each USE flag pulls in, as in deltona's extras.
	local -A provides=(
		[admin]="keyring paramiko platformdirs watchdog"
		[chrome]="cryptography keyring platformdirs"
		[desktop]="pydbus pygobject pyperclip"
		[git]="gidgethub gitpython keyring platformdirs"
		[media]="keyring mutagen platformdirs send2trash"
		[string]="pyyaml unidecode yt-dlp"
		[wine]="pexpect platformdirs psutil python-xz"
		[www]="beautifulsoup4 html5lib keyring pillow"
	)
	# The optional packages each command imports, from deltona 0.7.0's source including imports
	# inside function bodies. A command is not installed unless the enabled flags provide all of
	# them. Commands not listed need none. chrome-dump lists what its secrets subcommands need.
	local -A needs=(
		[cddb-query]="keyring"
		[check-bookmarks-html]="beautifulsoup4 platformdirs"
		[chrome-dump]="cryptography keyring platformdirs"
		[clean-old-kernels-modules]="keyring platformdirs watchdog"
		[connect-g603]="pydbus pygobject"
		[cssq]="beautifulsoup4"
		[encode-dashcam]="send2trash"
		[fix-pwa-icon]="pillow"
		[git-checkout-default-branch]="gidgethub gitpython keyring"
		[git-co-default-branch]="gidgethub gitpython keyring"
		[git-open]="gidgethub gitpython keyring"
		[git-rebase-default-branch]="gidgethub gitpython keyring"
		[hlg2sdr]="send2trash"
		[htmltree]="keyring platformdirs watchdog"
		[inhibit-notifications]="pydbus"
		[json2yaml]="pyyaml"
		[kconfig-to-commands]="keyring platformdirs watchdog"
		[kconfig-to-json]="keyring platformdirs watchdog"
		[ke-ebook-ex]="send2trash"
		[kill-gamescope]="psutil"
		[kill-wine]="psutil"
		[list-luks-dead-disks]="keyring platformdirs watchdog"
		[merge-dependabot-prs]="gidgethub keyring"
		[merge-pre-commit-prs]="gidgethub keyring"
		[mvid-rename]="send2trash"
		[patch-bundle]="keyring platformdirs watchdog"
		[rclone-bisyncd]="keyring platformdirs watchdog"
		[rclone-download]="keyring platformdirs watchdog"
		[rclone-drive-changes]="keyring platformdirs watchdog"
		[retry-gh-jobs]="gidgethub keyring"
		[sanitize]="yt-dlp"
		[show-disks]="keyring platformdirs watchdog"
		[slug-rename]="keyring platformdirs watchdog"
		[smv]="keyring paramiko platformdirs watchdog"
		[systemd-reset-tpm-cryptenroll]="keyring platformdirs watchdog"
		[tbc2srt]="send2trash"
		[umpv]="platformdirs"
		[unregister-wine-assocs]="psutil"
		[upload-to-imgbb]="keyring pyperclip"
		[wineshell]="pexpect"
	)
	local cmd flag need provided=" "
	for flag in "${!provides[@]}"; do
		use "${flag}" && provided+="${provides[${flag}]} "
	done
	for cmd in "${!needs[@]}"; do
		for need in ${needs[${cmd}]}; do
			if [[ ${provided} != *" ${need} "* ]]; then
				rm "${ED}/usr/bin/${cmd}" "${ED}/usr/lib/python-exec/python"*/"${cmd}" || die
				break
			fi
		done
	done
}

EPYTEST_PLUGINS=( pytest-asyncio pytest-mock )
distutils_enable_tests pytest
