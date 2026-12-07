# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DOTNET_PKG_COMPAT=9.0
NUGETS="
	microsoft.csharp@4.7.0
	system.numerics.vectors@4.6.1
	system.runtime.compilerservices.unsafe@6.1.2
	system.text.encoding.codepages@9.0.9
"

inherit dotnet-pkg

DESCRIPTION="Read Unreal Engine packages and decompile UnrealScript (UELib command line)"
HOMEPAGE="https://github.com/EliotVU/Unreal-Library"
SRC_URI="
	https://github.com/EliotVU/Unreal-Library/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
	${NUGET_URIS}
"
S="${WORKDIR}/Unreal-Library-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DOTNET_PKG_PROJECTS=( "${S}/CLI/Eliot.UELib.CLI.csproj" )
# The library multi-targets net48 to net9.0; build only the SDK's own.
DOTNET_PKG_RESTORE_EXTRA_ARGS=( "-p:TargetFrameworks=net${DOTNET_PKG_COMPAT}" )
DOTNET_PKG_BUILD_EXTRA_ARGS=( "-p:TargetFrameworks=net${DOTNET_PKG_COMPAT}" )

src_install() {
	dotnet-pkg_src_install
	dotnet-pkg-base_dolauncher "/usr/share/${P}/Eliot.UELib.CLI" uelib
	dodoc CHANGELOG.md README.md
}
