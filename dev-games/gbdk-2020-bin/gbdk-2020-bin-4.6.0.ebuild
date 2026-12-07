# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Game Boy, Sega Master System/Game Gear and NES development kit"
HOMEPAGE="https://gbdk.org/ https://github.com/gbdk-2020/gbdk-2020"
SRC_URI="https://github.com/gbdk-2020/gbdk-2020/releases/download/${PV}/gbdk-linux64.tar.gz
	-> ${P}.tar.gz"
S="${WORKDIR}/gbdk"

# Prebuilt: GBDK needs SDCC at an SVN trunk revision with its own patches,
# which has no source release to build from. See licenses/ for the mapping.
LICENSE="GPL-2-with-linking-exception GPL-2+ GPL-3+ CC0-1.0 lcc MIT Unlicense ZLIB"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="strip"

QA_PREBUILT="usr/lib*/gbdk/*"

src_install() {
	local dir
	dir="/usr/$(get_libdir)/gbdk"
	insinto "${dir}"
	doins -r bin include lib libexec
	fperms -R +x "${dir}/bin" "${dir}/libexec"

	# GBDK's tools with unique names; lcc and the sd* tools stay under
	# GBDK_HOME, as they would clash with sys-devel/lcc and dev-embedded/sdcc.
	local tool
	for tool in bankpack gbcompress ihxcheck makebin makecom makenes png2asset \
		png2hicolorgb romusage; do
		dosym -r "${dir}/bin/${tool}" "/usr/bin/${tool}"
	done

	newenvd - 99gbdk <<-EOF2
		GBDK_HOME="${EPREFIX}${dir}/"
	EOF2

	dodoc ChangeLog README asmlnk_manual.txt gbdk_manual.pdf sdccman.pdf
	dodoc -r licenses
	docinto examples
	dodoc -r examples/.
}
