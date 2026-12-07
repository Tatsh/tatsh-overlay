# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DOTNET_PKG_COMPAT=9.0
NUGETS="
	avalonia.angle.windows.natives@2.1.25547.20250602
	avalonia.buildservices@11.3.1
	avalonia.controls.colorpicker@11.3.8
	avalonia.controls.datagrid@11.3.8
	avalonia.desktop@11.3.8
	avalonia.diagnostics@11.3.8
	avalonia.fonts.inter@11.3.8
	avalonia.freedesktop@11.3.8
	avalonia.native@11.3.8
	avalonia.reactiveui@11.3.8
	avalonia.remote.protocol@11.3.8
	avalonia.skia@11.3.8
	avalonia.themes.fluent@11.3.8
	avalonia.themes.simple@11.3.8
	avalonia.win32@11.3.8
	avalonia.x11@11.3.8
	avalonia@11.1.0
	avalonia@11.1.5
	avalonia@11.3.8
	communitytoolkit.mvvm@8.4.0
	dialoghost.avalonia@0.8.1
	downloader@4.0.3
	dynamicdata@8.4.1
	fftsharp@1.1.6
	harfbuzzsharp.nativeassets.linux@8.3.1.1
	harfbuzzsharp.nativeassets.macos@8.3.1.1
	harfbuzzsharp.nativeassets.webassembly@8.3.1.1
	harfbuzzsharp.nativeassets.win32@8.3.1.1
	harfbuzzsharp@8.3.1.1
	k4os.compression.lz4@1.3.8
	libdeflate.native@1.19.0
	libdeflate.net@1.19.0
	managedbass.fftsignalprovider@1.0.1
	managedbass@3.1.1
	messagebox.avalonia@3.3.0
	microcom.runtime@0.11.0
	microsoft.dotnet.platformabstractions@3.1.6
	microsoft.extensions.dependencyinjection.abstractions@8.0.2
	microsoft.extensions.logging.abstractions@8.0.3
	mono.options@6.12.0.148
	reactiveui@20.1.1
	sharpcompress@0.41.0
	sixlabors.imagesharp@3.1.12
	skiasharp.nativeassets.linux@2.88.9
	skiasharp.nativeassets.macos@2.88.9
	skiasharp.nativeassets.webassembly@2.88.9
	skiasharp.nativeassets.win32@2.88.9
	skiasharp@2.88.9
	splat@15.1.1
	system.buffers@4.6.0
	system.componentmodel.annotations@5.0.0
	system.io.pipelines@8.0.0
	system.reactive@6.0.0
	system.reactive@6.0.1
	tmds.dbus.protocol@0.21.2
	xboxtoolkit@1.3.2
	zstdsharp.port@0.8.6
"

inherit desktop dotnet-pkg xdg

DESCRIPTION="Original Xbox ISO repacker, scrubber and CCI converter"
HOMEPAGE="https://github.com/Team-Resurgent/Repackinator"
SRC_URI="
	https://github.com/Team-Resurgent/Repackinator/archive/refs/tags/V${PV}.tar.gz -> ${P}.gh.tar.gz
	${NUGET_URIS}
"
S="${WORKDIR}/Repackinator-${PV}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

DOTNET_PKG_PROJECTS=(
	"${S}/Repackinator/Repackinator.UI.csproj"
	"${S}/Repackinator.Shell/Repackinator.Shell.csproj"
)

# ReadyToRun would need the Crossgen2 compiler package; it only speeds up
# start-up.
DOTNET_PKG_RESTORE_EXTRA_ARGS=( -p:PublishReadyToRun=false )
DOTNET_PKG_BUILD_EXTRA_ARGS=( -p:PublishReadyToRun=false )

# The About window's music needs the proprietary BASS library, which upstream
# bundles prebuilt; it is not installed, and the patch lets the window run
# silently without it.
PATCHES=( "${FILESDIR}/${PN}-optional-bass.patch" )

src_prepare() {
	# Upstream targets net8.0; build for the SDK's own runtime.
	sed -i "s|<TargetFramework>net8.0</TargetFramework>|<TargetFramework>net${DOTNET_PKG_COMPAT}</TargetFramework>|" \
		Repackinator/Repackinator.UI.csproj Repackinator.Core/Repackinator.Core.csproj \
		Repackinator.Shell/Repackinator.Shell.csproj || die
	dotnet-pkg_src_prepare
}

src_install() {
	dotnet-pkg_src_install
	rm "${ED}/usr/share/${P}"/{bass.dll,libbass.dylib,libbass.so} || die

	dotnet-pkg-base_dolauncher "/usr/share/${P}/repackinator.ui" repackinator
	dotnet-pkg-base_dolauncher "/usr/share/${P}/repackinator.shell" repackinator-shell

	domenu Linux/share/applications/repackinator.desktop
	insinto /usr/share/icons
	doins -r Linux/share/icons/hicolor
	insinto /usr/share/mime/packages
	doins Linux/share/mime/packages/application-x-cci.xml
	dodoc README.md
}
