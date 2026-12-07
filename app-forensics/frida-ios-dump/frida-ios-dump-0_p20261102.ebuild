# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..14} )

inherit python-single-r1

COMMIT="42c933a0f57ab1da4d26e111e5f4890118777549"
BRIDGE_PV="8.0.6"

DESCRIPTION="Pull a decrypted IPA from a jailbroken iOS device using Frida"
HOMEPAGE="https://github.com/AloneMonkey/frida-ios-dump"
SRC_URI="https://github.com/AloneMonkey/frida-ios-dump/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz
	https://registry.npmjs.org/frida-objc-bridge/-/frida-objc-bridge-${BRIDGE_PV}.tgz"
S="${WORKDIR}/${PN}-${COMMIT}"

# MIT for the dumper; the bundled frida-objc-bridge is LGPL-2.0 with the
# wxWindows exception.
LICENSE="MIT wxWinLL-3.1"
SLOT="0"
KEYWORDS="~amd64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

# shellcheck disable=SC2016
RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/paramiko-3[${PYTHON_USEDEP}]
		>=dev-python/scp-0.15[${PYTHON_USEDEP}]
		>=dev-python/tqdm-4.66[${PYTHON_USEDEP}]
		dev-util/frida-tools[${PYTHON_USEDEP}]
		>=virtual/frida-17.23.3[${PYTHON_USEDEP}]
		<virtual/frida-18[${PYTHON_USEDEP}]
	')
"

src_prepare() {
	default
	# The agent (dump.js) and the Objective-C bridge it is compiled against are
	# installed as data, not next to the executable.
	sed -i "s|^script_dir = .*|script_dir = '${EPREFIX}/usr/share/${PN}'|" dump.py || die
	grep -q "^script_dir = '${EPREFIX}/usr/share/${PN}'" dump.py || die "script_dir patch failed"
}

src_install() {
	insinto "/usr/share/${PN}"
	doins dump.js package.json
	insinto "/usr/share/${PN}/node_modules/frida-objc-bridge"
	doins -r "${WORKDIR}"/package/.

	python_newscript dump.py "${PN}"
	einstalldocs
}
