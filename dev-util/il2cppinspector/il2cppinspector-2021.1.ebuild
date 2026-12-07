# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DOTNET_PKG_COMPAT=9.0
NUGETS="
	commandlineparser@2.6.0
	cxxdemangler@0.2.4.11
	dnlib@3.3.2
	mcmaster.netcore.plugins@1.3.1
	microsoft.dotnet.platformabstractions@3.1.0
	microsoft.extensions.dependencymodel@3.1.0
	microsoft.netcore.dotnetapphost@2.0.0
	microsoft.netcore.dotnethostpolicy@2.0.0
	microsoft.netcore.dotnethostresolver@2.0.0
	microsoft.netcore.jit@2.0.0
	microsoft.netcore.platforms@1.0.1
	microsoft.netcore.runtime.coreclr@2.0.0
	microsoft.netcore.targets@1.0.1
	microsoft.netcore.targets@3.0.0
	microsoft.win32.primitives@4.0.1
	netstandard.library@1.6.0
	runtime.native.system.io.compression@4.1.0
	runtime.native.system.net.http@4.0.1
	runtime.native.system.security.cryptography@4.0.0
	runtime.native.system@4.0.0
	system.appcontext@4.1.0
	system.buffers@4.0.0
	system.collections.concurrent@4.0.12
	system.collections@4.0.11
	system.console@4.0.0
	system.diagnostics.debug@4.0.11
	system.diagnostics.diagnosticsource@4.0.0
	system.diagnostics.tools@4.0.1
	system.diagnostics.tracing@4.1.0
	system.globalization.calendars@4.0.1
	system.globalization.extensions@4.0.1
	system.globalization@4.0.11
	system.io.compression.zipfile@4.0.1
	system.io.compression@4.1.0
	system.io.filesystem.primitives@4.0.1
	system.io.filesystem@4.0.1
	system.io@4.1.0
	system.linq.expressions@4.1.0
	system.linq@4.1.0
	system.net.http@4.1.0
	system.net.primitives@4.0.11
	system.net.sockets@4.1.0
	system.objectmodel@4.0.12
	system.reflection.emit.ilgeneration@4.0.1
	system.reflection.emit.lightweight@4.0.1
	system.reflection.emit.lightweight@4.7.0
	system.reflection.emit@4.0.1
	system.reflection.emit@4.7.0
	system.reflection.extensions@4.0.1
	system.reflection.primitives@4.0.1
	system.reflection.typeextensions@4.1.0
	system.reflection.typeextensions@4.7.0
	system.reflection@4.1.0
	system.resources.resourcemanager@4.0.1
	system.runtime.extensions@4.1.0
	system.runtime.handles@4.0.1
	system.runtime.interopservices.runtimeinformation@4.0.0
	system.runtime.interopservices@4.1.0
	system.runtime.numerics@4.0.1
	system.runtime@4.1.0
	system.security.cryptography.algorithms@4.2.0
	system.security.cryptography.cng@4.2.0
	system.security.cryptography.csp@4.0.0
	system.security.cryptography.encoding@4.0.0
	system.security.cryptography.openssl@4.0.0
	system.security.cryptography.primitives@4.0.0
	system.security.cryptography.x509certificates@4.1.0
	system.text.encoding.extensions@4.0.11
	system.text.encoding@4.0.11
	system.text.json@4.7.0
	system.text.regularexpressions@4.1.0
	system.threading.tasks.extensions@4.0.0
	system.threading.tasks@4.0.11
	system.threading.timer@4.0.1
	system.threading@4.0.11
	system.valuetuple@4.5.0
	system.xml.readerwriter@4.0.11
	system.xml.xdocument@4.0.11
"

inherit dotnet-pkg

# The Bin2Object git submodule.
BIN2OBJECT_COMMIT="f24c4575bdd91977ea30e810fe03ab70672c912a"

DESCRIPTION="Extract types, metadata and IDA/Ghidra scripts from Unity IL2CPP binaries"
HOMEPAGE="https://github.com/djkaty/Il2CppInspector"
SRC_URI="
	https://github.com/djkaty/Il2CppInspector/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/djkaty/Bin2Object/archive/${BIN2OBJECT_COMMIT}.tar.gz
		-> Bin2Object-${BIN2OBJECT_COMMIT}.gh.tar.gz
	${NUGET_URIS}
"
S="${WORKDIR}/Il2CppInspector-${PV}"

LICENSE="AGPL-3 MIT"
SLOT="0"
KEYWORDS="~amd64"

# Only the command-line tool: the GUI is WPF and Windows-only.
DOTNET_PKG_PROJECTS=( "${S}/Il2CppInspector.CLI/Il2CppInspector.CLI.csproj" )
DOTNET_PKG_BAD_PROJECTS=(
	"${S}/Il2CppInspector.GUI/Il2CppInspector.GUI.csproj"
	"${S}/Il2CppTests/Il2CppTests.csproj"
)

# The CLI project hardcodes a single-file win-x64 build.
DOTNET_PKG_RESTORE_EXTRA_ARGS=( -p:RuntimeIdentifier=linux-x64 -p:PublishSingleFile=false )
DOTNET_PKG_BUILD_EXTRA_ARGS=( -p:RuntimeIdentifier=linux-x64 -p:PublishSingleFile=false )

src_prepare() {
	rmdir Bin2Object || die
	mv "${WORKDIR}/Bin2Object-${BIN2OBJECT_COMMIT}" Bin2Object || die

	# Upstream targets the long unsupported netcoreapp3.1/netstandard2.1.
	local proj
	for proj in Il2CppInspector.CLI/Il2CppInspector.CLI.csproj \
		Il2CppInspector.Common/Il2CppInspector.csproj Bin2Object/Bin2Object/Bin2Object.csproj; do
		sed -i -E "s#<TargetFramework>(netcoreapp3.1|netstandard2.1)</TargetFramework>#<TargetFramework>net${DOTNET_PKG_COMPAT}</TargetFramework>#" \
			"${proj}" || die
		grep -q "<TargetFramework>net${DOTNET_PKG_COMPAT}</TargetFramework>" "${proj}" ||
			die "failed to retarget ${proj}"
	done

	dotnet-pkg_src_prepare
}

src_install() {
	dotnet-pkg_src_install
	dotnet-pkg-base_dolauncher "/usr/share/${P}/Il2CppInspector" "${PN}"
	dodoc README.md
}
