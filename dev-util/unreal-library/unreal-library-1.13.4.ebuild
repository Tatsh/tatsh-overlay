# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DOTNET_PKG_COMPAT=10.0
NUGETS="
	errorprone.net.coreanalyzers@0.1.2
	errorprone.net.structs@0.6.1-beta.1
	microsoft.csharp@4.7.0
	nerdbank.gitversioning@3.9.50
	system.io.hashing@10.0.8
	system.memory@4.6.3
	system.numerics.vectors@4.6.1
	system.runtime.compilerservices.unsafe@6.1.2
	system.text.encoding.codepages@10.0.8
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
# The library multi-targets net48 to net10.0; build only the SDK's own.
DOTNET_PKG_RESTORE_EXTRA_ARGS=( "-p:TargetFrameworks=net${DOTNET_PKG_COMPAT}" )
# Nerdbank.GitVersioning reads the version from git history, which a tarball lacks.
DOTNET_PKG_BUILD_EXTRA_ARGS=( "-p:TargetFrameworks=net${DOTNET_PKG_COMPAT}" "-p:NBGV_GitEngine=Disabled" )

src_install() {
	dotnet-pkg_src_install
	dotnet-pkg-base_dolauncher "/usr/share/${P}/Eliot.UELib.CLI" uelib
	dodoc CHANGELOG.md README.md
}
