# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake desktop xdg

MY_PN="VulkanCapsViewer"
# The Vulkan-Headers submodule: the generated extension tables need this
# exact header version.
VK_HEADERS_COMMIT="ca4ece43971296ea761ab4d80425b2bdc142db71"

DESCRIPTION="Vulkan hardware capability viewer and gpuinfo.org database client"
HOMEPAGE="https://vulkan.gpuinfo.org/ https://github.com/SaschaWillems/VulkanCapsViewer"
SRC_URI="
	https://github.com/SaschaWillems/VulkanCapsViewer/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/KhronosGroup/Vulkan-Headers/archive/${VK_HEADERS_COMMIT}.tar.gz
		-> vulkan-headers-${VK_HEADERS_COMMIT}.tar.gz
"
S="${WORKDIR}/${MY_PN}-${PV}"

LICENSE="LGPL-3 || ( Apache-2.0 MIT )"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+X wayland"
REQUIRED_USE="|| ( X wayland )"

DEPEND="
	dev-qt/qtbase:6[gui,network,widgets]
	media-libs/vulkan-loader
	X? ( x11-libs/libxcb:= )
	wayland? (
		dev-libs/wayland
		dev-qt/qtwayland:6
	)
"
RDEPEND="${DEPEND}"
BDEPEND="wayland? ( virtual/pkgconfig )"

PATCHES=( "${FILESDIR}/${PN}-system-loader.patch" )

src_prepare() {
	rmdir Vulkan-Headers || die
	mv "${WORKDIR}/Vulkan-Headers-${VK_HEADERS_COMMIT}" Vulkan-Headers || die
	sed -i -e 's/^Categories=Application;/Categories=/' vulkanCapsViewer.desktop || die
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DX11="$(usex X)"
		-DWAYLAND="$(usex wayland)"
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	domenu vulkanCapsViewer.desktop
	newicon -s 256 gfx/android_icon_256.png vulkanCapsViewer.png
	dodoc README.md
}
