# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DOTNET_PKG_COMPAT=9.0
NUGETS="
	castle.core@5.1.1
	claunia.encoding@1.9.1
	claunia.rsrcfork@1.1.0
	dotnetzip@1.13.8
	humanizer.core@2.14.1
	jetbrains.annotations@2021.2.0
	microsoft.bcl.asyncinterfaces@6.0.0
	microsoft.codeanalysis.analyzers@3.3.3
	microsoft.codeanalysis.common@4.5.0
	microsoft.codeanalysis.csharp.workspaces@4.5.0
	microsoft.codeanalysis.csharp@4.5.0
	microsoft.codeanalysis.workspaces.common@4.5.0
	microsoft.csharp@4.4.1
	microsoft.data.sqlite.core@8.0.19
	microsoft.entityframeworkcore.abstractions@8.0.19
	microsoft.entityframeworkcore.analyzers@8.0.19
	microsoft.entityframeworkcore.design@8.0.19
	microsoft.entityframeworkcore.proxies@8.0.19
	microsoft.entityframeworkcore.relational.design@1.1.6
	microsoft.entityframeworkcore.relational@1.1.6
	microsoft.entityframeworkcore.relational@8.0.19
	microsoft.entityframeworkcore.sqlite.core@8.0.19
	microsoft.entityframeworkcore.sqlite.design@1.1.6
	microsoft.entityframeworkcore.sqlite@1.1.6
	microsoft.entityframeworkcore.sqlite@8.0.19
	microsoft.entityframeworkcore@8.0.19
	microsoft.extensions.caching.abstractions@8.0.0
	microsoft.extensions.caching.memory@8.0.1
	microsoft.extensions.configuration.abstractions@8.0.0
	microsoft.extensions.dependencyinjection.abstractions@8.0.0
	microsoft.extensions.dependencyinjection.abstractions@8.0.2
	microsoft.extensions.dependencyinjection@8.0.1
	microsoft.extensions.dependencymodel@8.0.2
	microsoft.extensions.logging.abstractions@8.0.2
	microsoft.extensions.logging@8.0.1
	microsoft.extensions.options@8.0.2
	microsoft.extensions.primitives@8.0.0
	microsoft.netcore.platforms@1.1.0
	microsoft.netcore.platforms@1.1.1
	microsoft.netcore.platforms@2.0.0
	microsoft.netcore.platforms@3.1.0
	microsoft.netcore.platforms@3.1.1
	microsoft.netcore.targets@1.1.0
	microsoft.netcore.targets@1.1.3
	microsoft.win32.primitives@4.3.0
	microsoft.win32.registry@4.7.0
	mono.texttemplating@2.2.1
	netstandard.library@1.6.1
	newtonsoft.json@13.0.2
	plist-cil@2.2.0
	runtime.any.system.collections@4.3.0
	runtime.any.system.diagnostics.tools@4.3.0
	runtime.any.system.diagnostics.tracing@4.3.0
	runtime.any.system.globalization.calendars@4.3.0
	runtime.any.system.globalization@4.3.0
	runtime.any.system.io@4.3.0
	runtime.any.system.reflection.extensions@4.3.0
	runtime.any.system.reflection.primitives@4.3.0
	runtime.any.system.reflection@4.3.0
	runtime.any.system.resources.resourcemanager@4.3.0
	runtime.any.system.runtime.handles@4.3.0
	runtime.any.system.runtime.interopservices@4.3.0
	runtime.any.system.runtime@4.3.0
	runtime.any.system.text.encoding.extensions@4.3.0
	runtime.any.system.text.encoding@4.3.0
	runtime.any.system.threading.tasks@4.3.0
	runtime.any.system.threading.timer@4.3.0
	runtime.debian.8-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.fedora.23-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.fedora.24-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.native.system.io.compression@4.3.0
	runtime.native.system.net.http@4.3.0
	runtime.native.system.security.cryptography.apple@4.3.0
	runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.native.system@4.3.0
	runtime.opensuse.13.2-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.opensuse.42.1-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.osx.10.10-x64.runtime.native.system.security.cryptography.apple@4.3.0
	runtime.osx.10.10-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.rhel.7-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.ubuntu.14.04-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.ubuntu.16.04-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.ubuntu.16.10-x64.runtime.native.system.security.cryptography.openssl@4.3.0
	runtime.unix.microsoft.win32.primitives@4.3.0
	runtime.unix.system.console@4.3.0
	runtime.unix.system.console@4.3.1
	runtime.unix.system.diagnostics.debug@4.3.0
	runtime.unix.system.io.filesystem@4.3.0
	runtime.unix.system.net.primitives@4.3.0
	runtime.unix.system.net.sockets@4.3.0
	runtime.unix.system.private.uri@4.3.0
	runtime.unix.system.runtime.extensions@4.3.0
	sharpcompress@0.29.0
	sqlitepclraw.bundle_e_sqlite3@2.1.6
	sqlitepclraw.core@2.1.6
	sqlitepclraw.lib.e_sqlite3@2.1.6
	sqlitepclraw.provider.e_sqlite3@2.1.6
	system.appcontext@4.3.0
	system.buffers@4.3.0
	system.codedom@4.4.0
	system.codedom@4.7.0
	system.collections.concurrent@4.3.0
	system.collections.immutable@6.0.0
	system.collections@4.3.0
	system.commandline@2.0.0-beta1.20104.2
	system.componentmodel.annotations@4.7.0
	system.composition.attributedmodel@6.0.0
	system.composition.convention@6.0.0
	system.composition.hosting@6.0.0
	system.composition.runtime@6.0.0
	system.composition.typedparts@6.0.0
	system.composition@6.0.0
	system.console@4.3.0
	system.diagnostics.debug@4.3.0
	system.diagnostics.diagnosticsource@4.3.0
	system.diagnostics.eventlog@6.0.0
	system.diagnostics.tools@4.3.0
	system.diagnostics.tracing@4.3.0
	system.globalization.calendars@4.3.0
	system.globalization.extensions@4.3.0
	system.globalization@4.3.0
	system.io.compression.zipfile@4.3.0
	system.io.compression@4.3.0
	system.io.filesystem.primitives@4.3.0
	system.io.filesystem@4.3.0
	system.io.pipelines@6.0.3
	system.io@4.3.0
	system.linq.expressions@4.3.0
	system.linq@4.3.0
	system.management@4.7.0
	system.memory@4.5.3
	system.memory@4.5.4
	system.net.http@4.3.0
	system.net.nameresolution@4.3.0
	system.net.primitives@4.3.0
	system.net.primitives@4.3.1
	system.net.sockets@4.3.0
	system.objectmodel@4.3.0
	system.private.uri@4.3.0
	system.reflection.emit.ilgeneration@4.3.0
	system.reflection.emit.lightweight@4.3.0
	system.reflection.emit@4.3.0
	system.reflection.extensions@4.3.0
	system.reflection.metadata@6.0.1
	system.reflection.primitives@4.3.0
	system.reflection.typeextensions@4.3.0
	system.reflection@4.3.0
	system.resources.extensions@5.0.0
	system.resources.resourcemanager@4.3.0
	system.runtime.compilerservices.unsafe@4.5.0
	system.runtime.compilerservices.unsafe@6.0.0
	system.runtime.extensions@4.3.0
	system.runtime.extensions@4.3.1
	system.runtime.handles@4.3.0
	system.runtime.interopservices.runtimeinformation@4.3.0
	system.runtime.interopservices@4.3.0
	system.runtime.numerics@4.3.0
	system.runtime@4.3.0
	system.runtime@4.3.1
	system.security.accesscontrol@4.5.0
	system.security.accesscontrol@4.7.0
	system.security.cryptography.algorithms@4.3.0
	system.security.cryptography.cng@4.3.0
	system.security.cryptography.csp@4.3.0
	system.security.cryptography.encoding@4.3.0
	system.security.cryptography.openssl@4.3.0
	system.security.cryptography.primitives@4.3.0
	system.security.cryptography.x509certificates@4.3.0
	system.security.permissions@4.5.0
	system.security.principal.windows@4.3.0
	system.security.principal.windows@4.5.0
	system.security.principal.windows@4.7.0
	system.text.encoding.codepages@4.5.0
	system.text.encoding.codepages@4.7.1
	system.text.encoding.codepages@6.0.0
	system.text.encoding.extensions@4.3.0
	system.text.encoding@4.3.0
	system.text.regularexpressions@4.3.0
	system.threading.channels@6.0.0
	system.threading.tasks.extensions@4.3.0
	system.threading.tasks@4.3.0
	system.threading.threadpool@4.3.0
	system.threading.timer@4.3.0
	system.threading@4.3.0
	system.valuetuple@4.5.0
	system.xml.readerwriter@4.3.0
	system.xml.xdocument@4.3.0
	unclassified.netrevisiontask@0.3.0
"

inherit dotnet-pkg xdg

# The cuetools.net git submodule; Aaru compiles its FLAC codec sources.
CUETOOLS_COMMIT="e2c5bb3199c66cb2e17fd3a083564759e7dda703"

DESCRIPTION="Disc image management and creation for disks, tapes and optical media"
HOMEPAGE="https://www.aaru.app/ https://github.com/aaru-dps/Aaru"
SRC_URI="
	https://github.com/aaru-dps/Aaru/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/gchudov/cuetools.net/archive/${CUETOOLS_COMMIT}.tar.gz
		-> cuetools.net-${CUETOOLS_COMMIT}.gh.tar.gz
	${NUGET_URIS}
"
S="${WORKDIR}/Aaru-${PV}"

LICENSE="GPL-3 LGPL-2.1 MIT"
SLOT="0"
KEYWORDS="~amd64"

DOTNET_PKG_PROJECTS=( "${S}/Aaru/Aaru.csproj" )
DOTNET_PKG_BAD_PROJECTS=(
	"${S}/Aaru.Tests/Aaru.Tests.csproj"
	"${S}/Aaru.Tests.Devices/Aaru.Tests.Devices.csproj"
)

src_prepare() {
	rmdir Aaru.Compression/cuetools.net || die
	mv "${WORKDIR}/cuetools.net-${CUETOOLS_COMMIT}" Aaru.Compression/cuetools.net || die

	# Upstream pins the .NET 8 SDK and targets net8.0; build with the SDK here.
	rm global.json || die
	# A developer-only solution for a project the release does not include.
	rm Aaru.EntityFramework.sln || die
	local proj
	while IFS= read -r -d '' proj; do
		sed -i "s|<TargetFramework>net8.0</TargetFramework>|<TargetFramework>net${DOTNET_PKG_COMPAT}</TargetFramework>|" \
			"${proj}" || die
	done < <(find . -name '*.csproj' -not -path './CICMMetadata/*' -not -path './Aaru.Compression/cuetools.net/*' -print0)
	grep -q "<TargetFramework>net${DOTNET_PKG_COMPAT}</TargetFramework>" Aaru/Aaru.csproj ||
		die "failed to retarget"

	dotnet-pkg_src_prepare
}

src_install() {
	dotnet-pkg_src_install
	insinto /usr/share/mime/packages
	doins Aaru/aaruformat.xml
	dodoc Changelog.md NEEDED.md README.md
}
