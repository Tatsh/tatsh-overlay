# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module nodejs

DESCRIPTION="An HTTP toolkit for security research"
HOMEPAGE="https://hetty.xyz https://github.com/dstotijn/hetty"
SRC_URI="https://github.com/dstotijn/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-node_modules.tar.xz"
# hetty is MIT. The binary embeds the Go module dependencies (MIT, BSD, BSD-2,
# Apache-2.0, MPL-2.0) and the bundled Next.js admin UI (all MIT).
LICENSE="MIT BSD Apache-2.0 BSD-2 MPL-2.0"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.17.0:="

src_compile() {
	# The admin UI is a Next.js app that cmd/hetty/hetty.go embeds via go:embed
	# from cmd/hetty/admin. Build the static export from the vendored
	# node_modules and move it into that path before building the Go binary.
	# Node >=24 removed buffer.SlowBuffer, which Next 12's bundled jsonwebtoken
	# still dereferences; the shim restores it for the build only.
	export NODE_OPTIONS="--require ${FILESDIR}/${PN}-node-compat-shim.js"
	export NEXT_TELEMETRY_DISABLED=1

	pushd admin > /dev/null || die
	NEXT_PUBLIC_VERSION="${PV}" node_modules/.bin/next build || die "ui build failed"
	node_modules/.bin/next export -o dist || die "ui export failed"
	popd > /dev/null || die

	mv admin/dist cmd/hetty/admin || die

	# CGO is not needed (the badger database backend is pure Go) and upstream
	# builds with it disabled.
	CGO_ENABLED=0 ego build -ldflags "-X main.version=${PV}" ./cmd/hetty
}

src_install() {
	dobin "${PN}"
	einstalldocs
}
