# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DOTNET_PKG_COMPAT=10.0
NUGETS="
	avalonia@11.3.12
	avalonia.angle.windows.natives@2.1.25547.20250602
	avalonia.buildservices@11.3.2
	avalonia.desktop@11.3.12
	avalonia.freedesktop@11.3.12
	avalonia.native@11.3.12
	avalonia.remote.protocol@11.3.12
	avalonia.skia@11.3.12
	avalonia.themes.fluent@11.3.12
	avalonia.win32@11.3.12
	avalonia.x11@11.3.12
	binaryobjectscanner@3.10.0
	blake3@3.0.2
	bouncycastle.netcore@2.2.1
	grindcore@0.10.0
	grindcore.sharpcompress@0.50.8
	harfbuzzsharp@8.3.1.1
	harfbuzzsharp.nativeassets.linux@8.3.1.1
	harfbuzzsharp.nativeassets.macos@8.3.1.1
	harfbuzzsharp.nativeassets.webassembly@8.3.1.1
	harfbuzzsharp.nativeassets.win32@8.3.1.1
	libird@1.1.0
	microcom.runtime@0.11.0
	microsoft.management.infrastructure@3.0.0
	microsoft.management.infrastructure.runtime.unix@3.0.0
	microsoft.management.infrastructure.runtime.win@3.0.0
	microsoft.netcore.platforms@1.1.0
	microsoft.netcore.platforms@1.1.1
	microsoft.netcore.targets@1.1.0
	newtonsoft.json@13.0.4
	runtime.native.system@4.3.0
	runtime.native.system.net.http@4.3.0
	runtime.native.system.security.cryptography.openssl@4.3.2
	sabretools.commandline@1.6.0
	sabretools.hashing@2.0.0
	sabretools.hashing@2.2.0
	sabretools.io@2.4.0
	sabretools.redumplib@3.6.2
	sabretools.serialization@3.3.0
	skiasharp@2.88.9
	skiasharp.nativeassets.linux@2.88.9
	skiasharp.nativeassets.macos@2.88.9
	skiasharp.nativeassets.webassembly@2.88.9
	skiasharp.nativeassets.win32@2.88.9
	system.io.hashing@11.0.0
	system.net.http@4.3.4
	system.text.encoding.codepages@11.0.0
	tmds.dbus.protocol@0.21.2
"

inherit desktop dotnet-pkg optfeature

DESCRIPTION="Media Preservation Frontend for redumper, Aaru and DiscImageCreator"
HOMEPAGE="https://github.com/SabreTools/MPF"
SRC_URI="
	https://github.com/SabreTools/MPF/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
	${NUGET_URIS}
"
S="${WORKDIR}/MPF-${PV}"

# Includes public domain CICM metadata code from Aaru.
LICENSE="MIT public-domain"
SLOT="0"
KEYWORDS="~amd64"

# MPF.UI (WPF/WinForms) is Windows-only; MPF.Avalonia is the portable GUI.
DOTNET_PKG_PROJECTS=(
	"${S}/MPF.Avalonia/MPF.Avalonia.csproj"
	"${S}/MPF.CLI/MPF.CLI.csproj"
	"${S}/MPF.Check/MPF.Check.csproj"
)
DOTNET_PKG_BAD_PROJECTS=(
	"${S}/MPF.UI/MPF.UI.csproj"
	"${S}/MPF.ExecutionContexts.Test/MPF.ExecutionContexts.Test.csproj"
	"${S}/MPF.Frontend.Test/MPF.Frontend.Test.csproj"
	"${S}/MPF.Processors.Test/MPF.Processors.Test.csproj"
)
# Every project multi-targets net20 to net11.0; NU1510 (a package that newer
# frameworks prune) is promoted to an error by TreatWarningsAsErrors.
DOTNET_PKG_RESTORE_EXTRA_ARGS=( "-p:TargetFrameworks=net${DOTNET_PKG_COMPAT}" -p:TreatWarningsAsErrors=false )
DOTNET_PKG_BUILD_EXTRA_ARGS=( "-p:TargetFrameworks=net${DOTNET_PKG_COMPAT}" -p:TreatWarningsAsErrors=false )

# Fall back to the dumping programs on PATH when the bundled Programs/ tree
# of the portable release is absent.
PATCHES=( "${FILESDIR}/${PN}-path-fallback.patch" )

src_install() {
	dotnet-pkg_src_install

	local exe name
	for exe in MPF:mpf MPF.CLI:mpf-cli MPF.Check:mpf-check; do
		dotnet-pkg-base_dolauncher "/usr/share/${P}/${exe%%:*}" "${exe#*:}"
	done

	newman MPF.Avalonia/MPF.1 mpf.1
	for name in CLI Check; do
		"${DOTNET_PKG_OUTPUT}/MPF.${name}" man > "${T}/mpf-${name,,}.1" || die
		doman "${T}/mpf-${name,,}.1"
	done

	make_desktop_entry mpf "Media Preservation Frontend" "" "AudioVideo;DiscBurning;"
	dodoc CHANGELIST.md README.md
}

pkg_postinst() {
	optfeature "dumping with Aaru" app-forensics/aaru
	optfeature "dumping with redumper" app-cdr/redumper
	optfeature "dumping with DiscImageCreator" app-cdr/discimagecreator
	optfeature "dumping Dreamcast GD-ROMs with dreamdump" app-cdr/dreamdump
}
