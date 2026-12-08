# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DOTNET_PKG_COMPAT=10.0
NUGETS="
	avalonia.angle.windows.natives@2.1.25547.20250602
	avalonia.avaloniaedit@11.4.1
	avalonia.buildservices@11.3.2
	avalonia.controls.colorpicker@11.3.14
	avalonia.desktop@11.3.14
	avalonia.diagnostics@11.3.14
	avalonia.freedesktop@11.3.14
	avalonia.native@11.3.14
	avalonia.reactiveui@11.3.8
	avalonia.remote.protocol@11.3.14
	avalonia.skia@11.3.14
	avalonia.themes.fluent@11.3.14
	avalonia.themes.simple@11.3.14
	avalonia.win32@11.3.14
	avalonia.x11@11.3.14
	avalonia@11.3.14
	communitytoolkit.mvvm@8.4.0
	dock.avalonia@11.3.0.2
	dock.controls.proportionalstackpanel@11.3.0.2
	dock.controls.recycling.model@11.3.0.2
	dock.controls.recycling@11.3.0.2
	dock.markupextension@11.3.0.2
	dock.model.mvvm@11.3.0.2
	dock.model@11.3.0.2
	dock.settings@11.3.0.2
	dotnet.bundle@0.9.13
	dynamicdata@8.4.1
	elfsharp@2.17.3
	fody@6.8.0
	harfbuzzsharp.nativeassets.linux@8.3.1.1
	harfbuzzsharp.nativeassets.macos@8.3.1.1
	harfbuzzsharp.nativeassets.webassembly@8.3.1.1
	harfbuzzsharp.nativeassets.win32@8.3.1.1
	harfbuzzsharp@8.3.1.1
	microcom.runtime@0.11.0
	reactiveui.fody@19.5.41
	reactiveui@19.5.41
	reactiveui@20.1.1
	skiasharp.nativeassets.linux@2.88.9
	skiasharp.nativeassets.macos@2.88.9
	skiasharp.nativeassets.webassembly@2.88.9
	skiasharp.nativeassets.win32@2.88.9
	skiasharp@2.88.9
	splat@15.1.1
	system.componentmodel.annotations@5.0.0
	system.reactive@6.0.0
	system.reactive@6.0.1
	tmds.dbus.protocol@0.21.3
"

inherit desktop dotnet-pkg toolchain-funcs

MY_PN="MesenCE"

DESCRIPTION="Multi-system emulator and debugger (NES, SNES, GB/GBA, PCE, SMS/GG, WS)"
HOMEPAGE="https://github.com/nesdev-org/MesenCE"
SRC_URI="
	https://github.com/nesdev-org/MesenCE/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
	${NUGET_URIS}
"
S="${WORKDIR}/${MY_PN}-${PV}"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-libs/libevdev
	media-libs/libsdl2
	x11-libs/libX11
"
RDEPEND="${DEPEND}"
BDEPEND="
	app-arch/zip
	virtual/pkgconfig
"

DOTNET_PKG_PROJECTS=( "${S}/UI/UI.csproj" )

src_prepare() {
	# net8.0 reaches its end of life; the SDK pin is for 8.0.
	# The project defaults to win-x64; the makefile overrides it with -r.
	sed -i -e "s|<TargetFramework>net8.0<|<TargetFramework>net${DOTNET_PKG_COMPAT}<|" \
		-e "s|<RuntimeIdentifier>win-x64<|<RuntimeIdentifier>linux-x64<|" UI/UI.csproj || die
	rm UI/global.json || die
	dotnet-pkg_src_prepare
}

src_compile() {
	# Respect the toolchain and flags: no forced clang, -O3, LTO or static
	# libstdc++.
	emake USE_GCC=true CC="$(tc-getCC)" CXX="$(tc-getCXX)" \
		MESENFLAGS="-m64 ${CXXFLAGS}" LINKOPTIONS="${LDFLAGS}" \
		LTO=false STATICLINK=false SYSTEM_LIBEVDEV=true core

	# The UI embeds the native libraries (MesenCore, SkiaSharp, HarfBuzzSharp)
	# as Dependencies.zip and extracts them into the user's Mesen folder on
	# start. The first publish collects them, the second embeds the archive.
	# Portage cannot strip the copy embedded in the .NET assembly.
	# shellcheck disable=SC2086
	if ! has nostrip ${FEATURES}; then
		$(tc-getSTRIP) --strip-unneeded InteropDLL/obj.linux-x64/MesenCore.so || die
	fi
	mkdir -p bin/linux-x64/Release || die
	cp InteropDLL/obj.linux-x64/MesenCore.so bin/linux-x64/Release/ || die
	local args=( -c Release -p:OptimizeUi=true -r linux-x64 --no-self-contained
		-p:PublishSingleFile=false -p:PublishReadyToRun=false
		-p:TreatWarningsAsErrors=false )
	pushd UI > /dev/null || die
	edotnet publish "${args[@]}"
	edotnet publish "${args[@]}"
	popd > /dev/null || die
}

src_install() {
	insinto "/usr/share/${P}"
	doins -r bin/linux-x64/Release/linux-x64/publish/.
	fperms +x "/usr/share/${P}/Mesen"
	dotnet-pkg-base_dolauncher "/usr/share/${P}/Mesen" mesen

	newicon UI/Assets/MesenIcon.png mesen.png
	make_desktop_entry mesen Mesen mesen "Game;Emulator;"
	dodoc README.md
}
