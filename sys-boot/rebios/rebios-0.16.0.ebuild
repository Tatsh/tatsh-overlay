# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..15} )

inherit mount-boot python-any-r1 secureboot toolchain-funcs

DESCRIPTION="EFI application that brings back legacy BIOS booting on UEFI-only systems"
HOMEPAGE="https://github.com/ReBIOS-Project/ReBIOS"
# The release tarball bundles the dependencies that get-deps would clone.
SRC_URI="https://github.com/ReBIOS-Project/ReBIOS/releases/download/v${PV}/${P}.tar.xz"

LICENSE="GPL-2"
# Bundled dependencies.
LICENSE+=" 0BSD BSD-2 LGPL-3 MIT || ( 0BSD Unlicense )"
SLOT="0"
KEYWORDS="-* ~amd64"

BDEPEND="${PYTHON_DEPS}"

src_compile() {
	# ReBIOS appends -march=x86-64 -mno-sse and the like after CFLAGS, so a -march in them cannot
	# put vector instructions into the hypervisor. SeaBIOS ignores CFLAGS and LDFLAGS.
	local myemakeargs=(
		CFLAGS="${CFLAGS}"
		CPPFLAGS="${CPPFLAGS}"
		LDFLAGS="${LDFLAGS}"
		HOST_CC="$(tc-getBUILD_CC)"
	)
	if tc-is-clang; then
		myemakeargs+=( TOOLCHAIN=llvm )
	else
		myemakeargs+=(
			CC="$(tc-getCC)"
			OBJCOPY="$(tc-getOBJCOPY)"
			SEABIOS_CC="$(tc-getCC)"
			SEABIOS_LD="$(tc-getLD)"
			SEABIOS_OBJCOPY="$(tc-getOBJCOPY)"
			SEABIOS_STRIP="$(tc-getSTRIP)"
		)
	fi
	emake "${myemakeargs[@]}"
}

src_install() {
	# For copying to the legacy OS's medium as /EFI/BOOT/BOOTX64.EFI.
	insinto "/usr/share/${PN}"
	doins "bin/${PN}.efi"
	insinto "/efi/EFI/${PN}"
	doins "bin/${PN}.efi"
	insinto /efi/loader/entries
	doins "${FILESDIR}/${PN}.conf"
	einstalldocs

	secureboot_auto_sign --in-place
}

pkg_postinst() {
	mount-boot_pkg_postinst

	elog "An entry named ReBIOS has been added for systemd-boot. By default SeaBIOS boots the drive"
	elog "ReBIOS started from, which needs a legacy boot sector. To boot other drives, put"
	elog "boot_drive=auto in /efi/EFI/${PN}/rebios.ini."
	elog "ReBIOS needs Intel VT-x or AMD-V enabled in the firmware settings."
	elog "To boot with Secure Boot enabled, set SECUREBOOT_SIGN_KEY and SECUREBOOT_SIGN_CERT and"
	elog "rebuild with USE=secureboot."
}
