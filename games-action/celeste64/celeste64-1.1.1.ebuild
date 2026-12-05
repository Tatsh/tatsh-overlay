# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DOTNET_PKG_COMPAT=9.0
NUGETS="
fosterframework@0.1.18-alpha
sharpgltf.core@1.0.0-alpha0031
sharpgltf.runtime@1.0.0-alpha0031
sledge.formats.map@1.1.5
sledge.formats@1.2.2
system.numerics.vectors@4.5.0
"

inherit cmake dotnet-pkg toolchain-funcs

FOSTER_PV="0.1.18-alpha"
MY_PN="Celeste64"

DESCRIPTION="Small 3D platformer made by the Celeste team for its 6th anniversary"
HOMEPAGE="https://github.com/EXOK/Celeste64 https://maddymakesgamesinc.itch.io/celeste64"
SRC_URI="https://github.com/EXOK/${MY_PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/FosterFramework/Foster/archive/refs/tags/v${FOSTER_PV}.tar.gz
		-> foster-${FOSTER_PV}.gh.tar.gz
	${NUGET_URIS}"
S="${WORKDIR}/${MY_PN}-${PV}"

LICENSE="MIT Celeste64-Content FMOD"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist mirror"

DEPEND="media-libs/libsdl2[opengl]"
RDEPEND="${DEPEND}"

QA_PREBUILT="usr/share/${P}/libfmod*.so*"

DOTNET_PKG_PROJECTS=( "${S}/${MY_PN}.csproj" )

src_prepare() {
	# Single-file, trimmed and self-contained output only matter to publish
	# and would pull in the ILLink task package; the launcher runs the build
	# against the system runtime instead.
	sed -i -e "s|<TargetFramework>net8.0</TargetFramework>|<TargetFramework>net${DOTNET_PKG_COMPAT}</TargetFramework>|" \
		-e '/<PublishSingleFile>\|<PublishTrimmed>\|<SelfContained>/d' \
		"${MY_PN}.csproj" || die
	grep -q "<TargetFramework>net${DOTNET_PKG_COMPAT}</TargetFramework>" "${MY_PN}.csproj" ||
		die "failed to retarget the project"
	dotnet-pkg_src_prepare

	# Upstream fetches and statically links SDL2 unless FOSTER_SDL2_LIBS is
	# set, then marks that target PIC, which fails for a plain library name.
	CMAKE_USE_DIR="${WORKDIR}/Foster-${FOSTER_PV}/Platform"
	sed -i -e '/POSITION_INDEPENDENT_CODE/d' "${CMAKE_USE_DIR}/CMakeLists.txt" || die
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DFOSTER_SDL2_LIBS="$($(tc-getPKG_CONFIG) --libs sdl2)"
		-DFOSTER_SDL2_INCLUDE="$($(tc-getPKG_CONFIG) --variable=includedir sdl2)/SDL2"
	)
	cmake_src_configure
	dotnet-pkg_src_configure
}

src_compile() {
	cmake_src_compile
	dotnet-pkg_src_compile
}

src_install() {
	dotnet-pkg_src_install
	dotnet-pkg-base_dolauncher "/usr/share/${P}/${MY_PN}" "${PN}"

	# Replace the copy from the NuGet package, which has SDL2 built in.
	insinto "/usr/share/${P}"
	doins "${CMAKE_USE_DIR}/libs/lib64/libFosterPlatform.so"
	doins -r Content
	dodoc ReadMe.md
}
