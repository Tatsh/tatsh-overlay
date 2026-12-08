# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
"

RUST_MIN_VER="1.100.0"

inherit cargo desktop xdg

DESCRIPTION="N64 emulator written in Rust"
HOMEPAGE="https://github.com/gopher64/gopher64"
PARALLEL_RDP_STANDALONE_SHA="c2d02a6c140775f34eca86b4c7c9af83598eac46"
RCHEEVOS_SHA="1433173220a7eaede6a9ed7a18e94117be1821e0"
SRC_URI="https://github.com/${PN}/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/gopher64/parallel-rdp-standalone/archive/${PARALLEL_RDP_STANDALONE_SHA}.tar.gz -> ${PN}-parallel-rdp-standalone-${PARALLEL_RDP_STANDALONE_SHA:0:7}.tar.gz
	https://github.com/RetroAchievements/rcheevos/archive/${RCHEEVOS_SHA}.tar.gz -> ${PN}-rcheevos-${RCHEEVOS_SHA:0:7}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-crates.tar.xz"

LICENSE="GPL-3"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 BSD-2 BSD Boost-1.0 CDLA-Permissive-2.0 ISC MIT MPL-2.0
	Unicode-3.0 Unlicense ZLIB BZIP2
	|| ( CC0-1.0 MIT-0 )
	|| ( GPL-3 )
"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="media-libs/freetype
	media-libs/vulkan-loader"
RDEPEND="${DEPEND}"

DOCS=( README.md )

src_prepare() {
	rmdir parallel-rdp/parallel-rdp-standalone || die
	mv "${WORKDIR}/parallel-rdp-standalone-${PARALLEL_RDP_STANDALONE_SHA}" parallel-rdp/parallel-rdp-standalone || die
	rmdir retroachievements/rcheevos || die
	mv "${WORKDIR}/rcheevos-${RCHEEVOS_SHA}" retroachievements/rcheevos || die
	# Upstream asks for Rust 1.100.1; the newest Rust in Gentoo is 1.100.0 and a point release adds
	# no language features.
	sed -e 's/^rust-version = "1.100.1"$/rust-version = "1.100.0"/' -i Cargo.toml || die
	# Let the toolchain decide; -flto=thin conflicts with the system flags.
	sed -re '/lto =.*/d' -i Cargo.toml || die
	sed -re '/.*\.flag\("-flto=thin"\);/d' -i build.rs || die
	# There is no git checkout to describe when building from a release tarball.
	sed -e 's|panic!("Failed to get git describe");|format!("v{}", env!("CARGO_PKG_VERSION"))|' -i build.rs || die
	sed -e '/retroachievements_build\.compile/a\
\    println!("cargo:rustc-link-arg=-lvulkan");\
\    println!("cargo:rustc-link-arg=-lfreetype");' -i build.rs || die
	default
}

src_install() {
	cargo_src_install
	einstalldocs
	make_desktop_entry "${PN}"

	local size
	for size in 128 256 512; do
		newicon -s "${size}" "data/icon/${PN}_${size}x${size}.png" "${PN}.png"
	done
	newicon -s 1024 "data/icon/${PN}.png" "${PN}.png"
}
