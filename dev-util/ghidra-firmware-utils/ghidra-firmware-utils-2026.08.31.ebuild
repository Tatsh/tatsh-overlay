# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_NAME="ghidra-firmware-utils"

inherit edo ghidra-extension toolchain-funcs

DESCRIPTION="Ghidra loaders and file systems for PC firmware (UEFI, coreboot, option ROMs)"
HOMEPAGE="https://github.com/al3xtjames/ghidra-firmware-utils"
SRC_URI="https://github.com/al3xtjames/${PN}/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
KEYWORDS="~amd64"

# TaskMonitor.checkCanceled() was renamed checkCancelled() in Ghidra 12.
PATCHES=( "${FILESDIR}/${PN}-ghidra-12.patch" )

src_compile() {
	# The EFI/Tiano decompressor that Gradle builds as a JNI library;
	# Application.getOSFile() finds it in os/<platform>.
	local jdk
	jdk="$(java-config -O)" || die
	# shellcheck disable=SC2086
	edo "$(tc-getCC)" ${CFLAGS} ${CPPFLAGS} -DCONFIG_JNI -fPIC -shared ${LDFLAGS} \
		-I"${jdk}/include" -I"${jdk}/include/linux" \
		-o os/linux_x86_64/libefidecompress.so src/efidecompress/c/efidecompress.c

	# Runs last: it removes src/ once the module jar is built.
	ghidra-extension_src_compile
}
