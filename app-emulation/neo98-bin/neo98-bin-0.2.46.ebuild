# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )

inherit desktop optfeature python-single-r1 xdg

MY_PN="${PN%-bin}"

DESCRIPTION="Windows 98 programs and games on Linux, with its own Windows core"
HOMEPAGE="https://github.com/horvath456/neo98"
SRC_URI="https://github.com/horvath456/neo98/releases/download/v${PV}/Neo98-linux-x64.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/NEO98.AppDir"

LICENSE="GPL-2 GPL-2+ GPL-3 LGPL-2.1+ MIT Apache-2.0-with-LLVM-exceptions BSD"
SLOT="0"
KEYWORDS="-* ~amd64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"
RESTRICT="bindist mirror strip"

RDEPEND="
	${PYTHON_DEPS}
	app-accessibility/at-spi2-core:2
	app-arch/cabextract
	dev-lang/nasm
	dev-libs/glib:2
	dev-libs/libinput
	dev-libs/wayland
	media-libs/harfbuzz
	media-libs/libglvnd
	media-libs/libsdl2
	media-libs/mesa
	media-libs/shaderc
	media-libs/vulkan-loader
	virtual/udev
	virtual/zlib
	x11-libs/cairo
	x11-libs/gdk-pixbuf:2
	x11-libs/gtk+:3
	x11-libs/libdrm
	x11-libs/libX11
	x11-libs/libXext
	x11-libs/pango
"

QA_PREBUILT="usr/libexec/${MY_PN}/*"

src_install() {
	# The system provides these: SDL2, shaderc, and the setup toolkit (QEMU, mtools,
	# cabextract, nasm, tesseract and a Python), which AppRun takes from PATH instead.
	rm -r usr/lib/neo98/{libSDL2-2.0.so.0,libshaderc.so.1,toolkit} || die

	insinto "/usr/libexec/${MY_PN}"
	doins -r AppRun usr
	fperms +x "/usr/libexec/${MY_PN}"/{AppRun,usr/bin/neo98-{cli,host,kms}}

	# AppRun finds its bundle from its own path, so it cannot be symlinked.
	newbin - "${MY_PN}" <<-EOF
	#!/bin/sh
	export NEO98_SHADERC_LIBRARY="${EPREFIX}/usr/$(get_libdir)/libshaderc_shared.so.1"
	exec "${EPREFIX}/usr/libexec/${MY_PN}/AppRun" "\$@"
	EOF

	doicon -s scalable neo98.svg
	sed -i 's/^Exec=AppRun$/Exec=neo98 --open %f/' neo98.desktop || die
	domenu neo98.desktop
	dodoc README.txt THIRD_PARTY.md FREEDOS-BOOT.md
}

pkg_postinst() {
	xdg_pkg_postinst
	elog "You need a full Windows 98 Second Edition CD image and its product key."
	optfeature "installing Windows in a QEMU machine (--qemu setup)" \
		"app-emulation/qemu[qemu_softmmu_targets_i386] sys-fs/mtools app-text/tesseract"
}
