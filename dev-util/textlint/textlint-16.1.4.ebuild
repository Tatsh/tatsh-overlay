# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo

DESCRIPTION="Pluggable natural language linter for text and Markdown"
HOMEPAGE="https://textlint.org/ https://github.com/textlint/textlint"
# The build tree (with the TypeScript toolchain) is only used to compile; the
# runtime tree holds the production dependencies that are installed.
SRC_URI="https://github.com/textlint/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-node_modules.tar.xz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${PN}-runtime-${PV}-node_modules.tar.xz"

LICENSE="MIT"
# Bundled runtime Node.js modules.
LICENSE+=" Apache-2.0 BlueOak-1.0.0 BSD ISC PSF-2"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="net-libs/nodejs"
BDEPEND="net-libs/nodejs"

src_compile() {
	# Builds the CLI and, through project references, its workspace packages.
	edo node node_modules/typescript/bin/tsc -b packages/textlint
}

src_install() {
	local app d rt
	app="/usr/$(get_libdir)/${PN}"
	rt="${WORKDIR}/${P}-runtime"

	dodir "${app}"
	cp -a "${rt}/node_modules" "${ED}${app}/" || die
	# The workspace packages compiled by tsc are exactly the ones the CLI uses.
	for d in packages/textlint packages/@textlint/*; do
		[[ -d ${d}/lib ]] || continue
		dodir "${app}/${d}"
		cp -a "${d}/package.json" "${d}/lib" "${ED}${app}/${d}/" || die
		if [[ -d ${d}/bin ]]; then
			cp -a "${d}/bin" "${ED}${app}/${d}/" || die
		fi
		if [[ -d ${rt}/${d}/node_modules ]]; then
			cp -a "${rt}/${d}/node_modules" "${ED}${app}/${d}/" || die
		fi
	done
	find "${ED}${app}" -name '*.tsbuildinfo' -delete || die

	dosym -r "${app}/packages/textlint/bin/textlint.js" /usr/bin/textlint
	einstalldocs
}
