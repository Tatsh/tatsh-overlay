# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic mount-boot secureboot

DESCRIPTION="Tetris clone that runs as a UEFI application"
HOMEPAGE="https://tatsh.github.io/tetris-efi/ https://github.com/Tatsh/tetris-efi"
SRC_URI="https://github.com/Tatsh/tetris-efi/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="-* ~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

DEPEND="
	sys-boot/gnu-efi
	test? ( dev-util/cmocka )
"

src_configure() {
	# Linked with a raw ld -shared, so LTO objects cannot be used. Host ISA
	# extensions such as AVX are not enabled by firmware.
	filter-lto
	filter-flags '-march=*' '-mtune=*'
	local mycmakeargs=(
		-DBUILD_ISO=OFF
		-DBUILD_TESTS="$(usex test)"
	)
	cmake_src_configure
}

src_install() {
	insinto "/efi/EFI/${PN}"
	doins "${BUILD_DIR}/tetris.efi"
	insinto /efi/loader/entries
	doins "${FILESDIR}/${PN}.conf"
	einstalldocs

	secureboot_auto_sign --in-place
}

pkg_postinst() {
	mount-boot_pkg_postinst

	elog "An entry named Tetris has been added for systemd-boot."
	elog "To boot with Secure Boot enabled, set SECUREBOOT_SIGN_KEY and"
	elog "SECUREBOOT_SIGN_CERT and rebuild with USE=secureboot."
}
