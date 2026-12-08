# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop go-module toolchain-funcs xdg

DESCRIPTION="Native API client for REST, gRPC, WebSocket and GraphQL"
HOMEPAGE="https://chapar.rest/ https://github.com/chapar-rest/chapar"
# The tag archive ships vendor/, including the tree-sitter C sources.
SRC_URI="https://github.com/chapar-rest/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="BSD"
# vendored modules; github.com/srwiley/scanx carries no license
LICENSE+=" Apache-2.0 BSD-2 || ( FTL GPL-2+ ) ISC LGPL-2.1 MIT WTFPL-2 all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
# The UI toolkit links the prebuilt wgpu-native static library from vendor/.
QA_PREBUILT="usr/bin/${PN}"

RDEPEND="
	media-libs/libglvnd[X]
	media-libs/vulkan-loader
	x11-libs/libX11
	x11-libs/libXcursor
	x11-libs/libXi
	x11-libs/libXinerama
	x11-libs/libXrandr
	x11-libs/libXxf86vm
"
DEPEND="${RDEPEND}"
BDEPEND=">=dev-lang/go-1.26.2"

src_prepare() {
	default
	# Go refuses to link archives carrying LLVM bitcode (.llvmbc); the
	# machine code is unaffected by dropping it.
	"$(tc-getOBJCOPY)" --remove-section=.llvmbc --remove-section=.llvmcmd \
		vendor/github.com/cogentcore/webgpu/wgpu/lib/linux/amd64/libwgpu_native.a || die
}

src_compile() {
	ego build -ldflags "-X github.com/chapar-rest/chapar/version.AppVersion=v${PV}" -o "${PN}" .
	ego build -o "${PN}-cli" ./cmd/chapar-cli
}

src_install() {
	dobin "${PN}" "${PN}-cli"
	newicon build/appicon.png "${PN}.png"
	make_desktop_entry "${PN}" Chapar "${PN}" "Network;Development;"
	einstalldocs
}
