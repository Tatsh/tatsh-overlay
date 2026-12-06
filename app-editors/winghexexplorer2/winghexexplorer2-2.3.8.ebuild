# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake wrapper

DESCRIPTION="Qt-based hex editor with AngelScript scripting support"
HOMEPAGE="https://github.com/Wing-summer/WingHexExplorer2"
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-full.tar.xz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="AGPL-3+"
SLOT="0"
KEYWORDS="~amd64"

# cpptrace (bundled) uses system libdwarf/zstd; qtbase provides the Qt modules.
RDEPEND="
	app-arch/zstd:=
	dev-libs/libdwarf
	dev-libs/openssl:=
	dev-qt/qtbase:6[concurrent,dbus,gui,network,widgets,xml]
"
DEPEND="${RDEPEND}"

src_prepare() {
	# Drop the Qt app-bundling deploy step: it copies system Qt plugins into the
	# image and rewrites their RPATH (fails, and is wrong for a system package
	# where Qt is an ordinary dependency).
	# shellcheck disable=SC2016
	sed -i '/qt6_generate_deploy_app_script/,/install(SCRIPT ${deploy_script})/d' \
		CMakeLists.txt || die
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DWINGHEX_ANGEL_LSP=OFF
		-DWINGHEX_BUILD_TEST=OFF
		-DWINGHEX_BUILD_TEST_PLUGIN=OFF
		-DCPPTRACE_USE_EXTERNAL_LIBDWARF=ON
		-DCPPTRACE_USE_EXTERNAL_ZSTD=ON
	)
	cmake_src_configure
}

src_install() {
	# The binary resolves its bundled shared libs (WingPlugin, fmt, cpptrace,
	# KSyntaxHighlighting, AngelScript) via RUNPATH $ORIGIN, and those libs would
	# collide with system copies in a shared libdir; keep the whole set in a
	# private directory and launch it through a wrapper.
	local dir
	dir="/usr/$(get_libdir)/${PN}"
	exeinto "${dir}"
	doexe "${BUILD_DIR}/WingHexExplorer2"
	local lib
	for lib in \
		"${BUILD_DIR}/WingPlugin/libWingPlugin.so" \
		"${BUILD_DIR}/3rdparty/fmt/libfmt.so.12"* \
		"${BUILD_DIR}/3rdparty/cpptrace/libcpptrace.so.1"* \
		"${BUILD_DIR}/3rdparty/WingCodeEdit/syntax-highlighting/libKSyntaxHighlighting.so" \
		"${BUILD_DIR}/3rdparty/AngelScript/sdk/angelscript/projects/cmake/libangelscript.so."* \
	; do
		cp -P "${lib}" "${ED}${dir}/" || die
	done
	make_wrapper "${PN}" "./WingHexExplorer2" "${dir}"
	dodoc README.md README_en.md
}
