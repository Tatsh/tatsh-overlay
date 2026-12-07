# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Recover Claude Code sessions after quota or rate-limit stops"
HOMEPAGE="https://github.com/softcane/cc-session-recover"
SRC_URI="https://github.com/softcane/cc-session-recover/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

RDEPEND=">=net-libs/nodejs-16"
BDEPEND="
	test? (
		app-misc/jq
		net-libs/nodejs[npm]
	)
"

src_test() {
	local -x npm_config_cache="${T}/npm-cache" npm_config_update_notifier=false
	bash scripts/test-fake-quota-flow.sh || die
	node scripts/test-configurable-recovery.js || die
}

src_install() {
	# The files npm would install (package.json "files"); bin/cli.js finds
	# its templates relative to itself.
	insinto "/usr/$(get_libdir)/node_modules/${PN}"
	doins -r bin lib scripts templates package.json session-recover.yaml .claude
	fperms +x "/usr/$(get_libdir)/node_modules/${PN}"/{bin/cli.js,scripts/{install-into-project,quota-watcher}.sh}
	fperms +x "/usr/$(get_libdir)/node_modules/${PN}"/.claude/{statusline-quota-cache.sh,hooks/log-stop-failure.sh}
	dosym -r "/usr/$(get_libdir)/node_modules/${PN}/bin/cli.js" "/usr/bin/${PN}"
	dodoc CHANGELOG.md README.md SECURITY.md
	dodoc -r docs
}
