# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop

DESCRIPTION="Multi-system emulator focused on accuracy and tool-assisted speedruns"
HOMEPAGE="https://tasvideos.org/BizHawk https://github.com/TASEmulators/BizHawk"
SRC_URI="https://github.com/TASEmulators/BizHawk/releases/download/${PV}/BizHawk-${PV}-linux-x64.tar.gz
	-> ${P}.tar.gz"
S="${WORKDIR}/BizHawk-${PV}-linux-x64"

# Prebuilt: the emulation cores are built with BizHawk's own waterbox cross
# toolchain from 30-odd submodules. The frontend is MIT; upstream describes the
# cores as a mix of GPL licences, some without stated terms.
LICENSE="MIT GPL-2+ GPL-3+ LGPL-2.1+ all-rights-reserved"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="bindist mirror strip"

RDEPEND="
	dev-dotnet/libgdiplus
	dev-lang/lua:5.4
	dev-lang/mono
	media-libs/openal
"

QA_PREBUILT="usr/lib*/bizhawk/*"

src_install() {
	local dir
	dir="/usr/$(get_libdir)/bizhawk"
	insinto "${dir}"
	doins -r .
	fperms +x "${dir}/EmuHawkMono.sh"

	sed -e "s|@INSTALL_DIR@|${EPREFIX}${dir}|" -e "s|@PV@|${PV}|" \
		"${FILESDIR}/bizhawk.sh" > "${T}/bizhawk" || die
	dobin "${T}/bizhawk"
	make_desktop_entry bizhawk BizHawk "" "Game;Emulator;"
}

pkg_postinst() {
	elog "bizhawk runs EmuHawk from ~/.local/share/bizhawk, a tree of links to"
	elog "the installation, so configuration, saves and firmware stay per user."
}
