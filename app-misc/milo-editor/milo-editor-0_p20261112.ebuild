# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DOTNET_PKG_COMPAT=10.0
NUGETS="
	bcnencoder.net@2.1.0
	biggustave@1.0.6
	imgui.net@1.91.6.1
	microsoft.dotnet.platformabstractions@2.0.3
	microsoft.extensions.dependencymodel@2.0.3
	microsoft.toolkit.highperformance@7.0.2
	nativelibraryloader@1.0.13
	newtonsoft.json@9.0.1
	pfim@0.11.3
	polysharp@1.10.0
	sharpgen.runtime.com@2.0.0-beta.13
	sharpgen.runtime@2.0.0-beta.13
	tinydialogsnet@2.0.0
	vk@1.0.25
	vortice.d3dcompiler@2.4.2
	vortice.direct3d11@2.4.2
	vortice.directx@2.4.2
	vortice.dxgi@2.4.2
	vortice.mathematics@1.4.25
"

inherit dotnet-pkg optfeature

MY_TAG="continuous-71"
# The MiloLib git submodule.
MILOLIB_COMMIT="05852f2b35456de92ad109ca3ce20d297d6811f2"
# Upstream's Veldrid fork is only published on its own NuGet feed.
VELDRID_PV="4.9.1-g40604dfc88"
VELDRID_FEED="https://git.sulfrix.com/api/packages/Sulfrix/nuget/package"

DESCRIPTION="Cross-platform editor for Harmonix Milo scene files (ImMilo)"
HOMEPAGE="https://github.com/ihatecompvir/MiloEditor"
SRC_URI="
	https://github.com/ihatecompvir/MiloEditor/archive/refs/tags/${MY_TAG}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/ihatecompvir/MiloLib/archive/${MILOLIB_COMMIT}.tar.gz
		-> MiloLib-${MILOLIB_COMMIT}.gh.tar.gz
	${NUGET_URIS}
"
for _veldrid in veldrid veldrid.metalbindings veldrid.openglbindings veldrid.sdl2 veldrid.startuputilities; do
	SRC_URI+=" ${VELDRID_FEED}/${_veldrid}/${VELDRID_PV}/${_veldrid}.${VELDRID_PV}.nupkg"
done
unset _veldrid
S="${WORKDIR}/MiloEditor-${MY_TAG}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="media-libs/libsdl2[video]"

# ImGui.NET's cimgui and TinyDialogsNet's native libraries.
QA_PREBUILT="usr/share/${P}/libcimgui.so usr/share/${P}/tinyfiledialogs.so"

# MiloEditor itself is WinForms and Windows-only; ImMilo is the portable editor.
DOTNET_PKG_PROJECTS=( "${S}/ImMilo/ImMilo.csproj" )
DOTNET_PKG_BAD_PROJECTS=( "${S}/MiloEditor/MiloEditor.csproj" )

src_prepare() {
	rmdir MiloLib || die
	mv "${WORKDIR}/MiloLib-${MILOLIB_COMMIT}" MiloLib || die
	# Lists upstream's own feed; everything comes from Portage.
	rm NuGet.config || die
	dotnet-pkg_src_prepare
}

src_install() {
	dotnet-pkg_src_install
	dotnet-pkg-base_dolauncher "/usr/share/${P}/ImMilo" "${PN}"
	dodoc README.md
}

pkg_postinst() {
	optfeature "file open and save dialogs" gnome-extra/zenity kde-apps/kdialog
}
