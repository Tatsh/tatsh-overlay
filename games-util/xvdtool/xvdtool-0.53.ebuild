# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DOTNET_PKG_COMPAT=9.0
NUGETS="
	discutils.core@0.15.1-ci0002
	discutils.ntfs@0.15.1-ci0002
	discutils.streams@0.15.1-ci0002
	discutils.vhd@0.15.1-ci0002
	microsoft.csharp@4.5.0
	microsoft.netcore.platforms@1.1.0
	microsoft.netcore.targets@1.1.0
	microsoft.win32.primitives@4.3.0
	ndesk.options.core@1.2.4
	portable.bouncycastle@1.8.5
	runtime.any.system.collections@4.3.0
	runtime.any.system.diagnostics.tracing@4.3.0
	runtime.any.system.globalization@4.3.0
	runtime.any.system.io@4.3.0
	runtime.any.system.reflection@4.3.0
	runtime.any.system.reflection.primitives@4.3.0
	runtime.any.system.resources.resourcemanager@4.3.0
	runtime.any.system.runtime@4.3.0
	runtime.any.system.runtime.handles@4.3.0
	runtime.any.system.runtime.interopservices@4.3.0
	runtime.any.system.text.encoding@4.3.0
	runtime.any.system.text.encoding.extensions@4.3.0
	runtime.any.system.threading.tasks@4.3.0
	runtime.debian.8-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.fedora.23-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.fedora.24-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.native.system@4.3.0
	runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.opensuse.13.2-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.opensuse.42.1-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.osx.10.10-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.rhel.7-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.ubuntu.14.04-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.ubuntu.16.04-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.ubuntu.16.10-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.unix.microsoft.win32.primitives@4.3.0
	runtime.unix.system.diagnostics.debug@4.3.0
	runtime.unix.system.io.filesystem@4.3.0
	runtime.unix.system.private.uri@4.3.0
	runtime.unix.system.runtime.extensions@4.3.0
	system.buffers@4.3.0
	system.collections@4.3.0
	system.data.datasetextensions@4.5.0
	system.diagnostics.debug@4.3.0
	system.diagnostics.tracing@4.3.0
	system.globalization@4.3.0
	system.io@4.3.0
	system.io.filesystem@4.3.0
	system.io.filesystem.driveinfo@4.3.0
	system.io.filesystem.primitives@4.3.0
	system.io.packaging@4.5.0
	system.private.uri@4.3.0
	system.reflection@4.3.0
	system.reflection.primitives@4.3.0
	system.resources.resourcemanager@4.3.0
	system.runtime@4.3.0
	system.runtime.extensions@4.3.0
	system.runtime.handles@4.3.0
	system.runtime.interopservices@4.3.0
	system.security.accesscontrol@4.3.0
	system.security.claims@4.3.0
	system.security.principal@4.3.0
	system.security.principal.windows@4.3.0
	system.text.encoding@4.3.0
	system.text.encoding.codepages@4.3.0
	system.text.encoding.extensions@4.3.0
	system.text.regularexpressions@4.3.0
	system.threading@4.3.0
	system.threading.tasks@4.3.0
	system.threading.tasks.extensions@4.3.0
	system.threading.thread@4.3.0
	system.xml.readerwriter@4.3.0
	system.xml.xmldocument@4.3.0
"

inherit dotnet-pkg

DESCRIPTION="Tools for Xbox One XVD/XVC packages and XBFS images"
HOMEPAGE="https://github.com/emoose/xvdtool"
SRC_URI="
	https://github.com/emoose/xvdtool/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	${NUGET_URIS}
"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

MY_TOOLS=( XVDTool XBFSTool DurangoKeyExtractor )
# Its xunit packages are not needed to build the tools.
DOTNET_PKG_BAD_PROJECTS=( "${S}/LibXboxOne.Tests/LibXboxOne.Tests.csproj" )
DOTNET_PKG_PROJECTS=(
	"${S}/XVDTool/XVDTool.csproj"
	"${S}/XBFSTool/XBFSTool.csproj"
	"${S}/DurangoKeyExtractor/DurangoKeyExtractor.csproj"
)

src_prepare() {
	# Upstream targets the long unsupported netcoreapp3.1.
	local tool
	for tool in "${MY_TOOLS[@]}"; do
		sed -i "s|<TargetFramework>netcoreapp3.1</TargetFramework>|<TargetFramework>net${DOTNET_PKG_COMPAT}</TargetFramework>|" \
			"${tool}/${tool}.csproj" || die
		grep -q "<TargetFramework>net${DOTNET_PKG_COMPAT}</TargetFramework>" "${tool}/${tool}.csproj" ||
			die "failed to retarget ${tool}"
	done

	dotnet-pkg_src_prepare
}

src_install() {
	dotnet-pkg_src_install

	local tool
	for tool in "${MY_TOOLS[@]}"; do
		dotnet-pkg-base_dolauncher "/usr/share/${P}/${tool}" "${tool,,}"
	done
	dodoc CHANGELOG.md README.md xvd_info.md
}
