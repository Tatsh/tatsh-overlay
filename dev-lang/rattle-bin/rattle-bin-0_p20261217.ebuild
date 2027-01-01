# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Built out of tree with rattle/bootstrap.sh at this commit: it needs a pinned Rust nightly with
# the musl target and hours of build time. Stages 4 and 5 matched, with the sha256 that
# mikolalysenko/ratnes pins in tools/preview-toolchain.sh.
MY_COMMIT="3237c1496bb7566637d2bacf51c67d8c984d4e56"

DESCRIPTION="Rust-like, dependently typed language with a verified x86 backend"
HOMEPAGE="https://github.com/anthropics/rattle"
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}.tar.xz"

LICENSE="Apache-2.0 Apache-2.0-with-LLVM-exceptions MIT Unlicense"
SLOT="0"
# The compiler runs on x86-64-v3 only.
KEYWORDS="-* ~amd64"
RESTRICT="strip"

QA_PREBUILT="usr/bin/rattle"

src_install() {
	dobin rattle
	insinto /usr/share/rattle
	doins -r library
	docinto notices
	dodoc -r notices/.
}
