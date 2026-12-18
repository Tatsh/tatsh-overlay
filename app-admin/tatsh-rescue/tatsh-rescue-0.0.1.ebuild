# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8
DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )
inherit distutils-r1 optfeature pypi

DESCRIPTION="Build and test a signed Gentoo rescue drive with an encrypted key vault"
HOMEPAGE="https://tatsh.github.io/tatsh-rescue/ https://github.com/Tatsh/tatsh-rescue"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="app-crypt/efitools
	app-crypt/gnupg
	app-crypt/sbsigntools
	>=app-emulation/virt-firmware-26.10[${PYTHON_USEDEP}]
	>=dev-python/anyio-4.16.0[${PYTHON_USEDEP}]
	>=dev-python/bascom-0.2.0[${PYTHON_USEDEP}]
	>=dev-python/click-8.5.1[${PYTHON_USEDEP}]
	>=dev-python/keyring-25.7.0[${PYTHON_USEDEP}]
	>=dev-python/niquests-3.21.5[${PYTHON_USEDEP}]
	>=dev-python/niquests-cache-0.2.4[${PYTHON_USEDEP}]
	>=dev-python/platformdirs-4.14.9[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2.14.4[${PYTHON_USEDEP}]
	>=dev-python/rich-15.0.0[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.16.0[${PYTHON_USEDEP}]
	dev-libs/openssl
	net-misc/rsync
	sys-fs/btrfs-progs
	sys-fs/cryptsetup
	sys-fs/dosfstools"
BDEPEND="test? (
	dev-python/mock[${PYTHON_USEDEP}]
)"

src_install() {
	distutils-r1_src_install
	doman "man/${PN}.1"
}

pkg_postinst() {
	optfeature "building the unified kernel image" "sys-apps/systemd[ukify]"
	optfeature "testing the drive in QEMU" app-emulation/qemu
	optfeature "testing the drive in VirtualBox" app-emulation/virtualbox
}

EPYTEST_DESELECT=(
	# QMP socket path under ${T} exceeds the AF_UNIX path limit
	tests/test_qemu.py::test_power_off_waits
	tests/test_qemu.py::test_power_off_waits_for_process
	tests/test_qemu.py::test_running_machine
)
EPYTEST_PLUGINS=( niquests-mock pytest-asyncio pytest-mock )
distutils_enable_tests pytest
