# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DOTNET_PKG_COMPAT=10.0
NUGETS="
	autarkysoft.bitcoin@0.28.0
	avalonia.angle.windows.natives@2.1.27548.20260419
	avalonia.buildservices@11.3.2
	avalonia.desktop@12.1.1
	avalonia.freedesktop.atspi@12.1.1
	avalonia.freedesktop@12.1.1
	avalonia.harfbuzz@12.1.1
	avalonia.native@12.1.1
	avalonia.remote.protocol@12.1.1
	avalonia.skia@12.1.1
	avalonia.themes.simple@12.1.1
	avalonia.win32@12.1.1
	avalonia.x11@12.1.1
	avalonia@12.1.1
	harfbuzzsharp.nativeassets.linux@8.3.1.3
	harfbuzzsharp.nativeassets.macos@8.3.1.3
	harfbuzzsharp.nativeassets.webassembly@8.3.1.3
	harfbuzzsharp.nativeassets.win32@8.3.1.3
	harfbuzzsharp@8.3.1.3
	microcom.runtime@0.11.6
	reactiveui.avalonia@12.1.1
	reactiveui.core@24.1.0
	reactiveui.disposables@7.0.0
	reactiveui.disposables@7.1.0
	reactiveui.primitives.avalonia@7.1.0
	reactiveui.primitives.core@7.1.0
	reactiveui.primitives@7.1.0
	reactiveui@24.1.0
	skiasharp.nativeassets.linux@3.119.4
	skiasharp.nativeassets.macos@3.119.4
	skiasharp.nativeassets.webassembly@3.119.4
	skiasharp.nativeassets.win32@3.119.4
	skiasharp@3.119.4
	splat.builder@20.2.0
	splat.core@20.2.0
	splat.logging@20.2.0
	splat@20.2.0
	tmds.dbus.protocol@0.94.1
"

inherit desktop dotnet-pkg

DESCRIPTION="Recover lost parts of Bitcoin private keys, mnemonics and passwords"
HOMEPAGE="https://github.com/Coding-Enthusiast/FinderOuter"
SRC_URI="
	https://github.com/Coding-Enthusiast/FinderOuter/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	${NUGET_URIS}
"
S="${WORKDIR}/FinderOuter-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DOTNET_PKG_PROJECTS=( "${S}/Src/FinderOuter/FinderOuter.csproj" )
DOTNET_PKG_BAD_PROJECTS=( "${S}/Src/Tests/Tests.csproj" )

src_install() {
	dotnet-pkg_src_install
	dotnet-pkg-base_dolauncher "/usr/share/${P}/FinderOuter" "${PN}"
	make_desktop_entry "${PN}" FinderOuter "" "Utility;Security;"
	dodoc CHANGELOG.md README.md
}
