# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module nodejs

DESCRIPTION="Self-hosted WebRTC screen sharing server"
HOMEPAGE="https://screego.net https://github.com/screego/server"
SRC_URI="https://github.com/screego/server/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-vendor.tar.xz
	https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}-node_modules.tar.xz"
LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

# The github repository is screego/server, so the archive extracts to server-.
S="${WORKDIR}/server-${PV}"

# go.mod declares go 1.26.0.
BDEPEND=">=dev-lang/go-1.26.0:="

src_configure() {
	# EAPI 8 does not export go-module's src_configure, so set the Go compile
	# environment (CC, GOARCH, buildmode=pie, buildvcs=false) explicitly.
	go-module_src_configure
}

src_compile() {
	# The React UI is built here and embedded into the Go binary via the
	# //go:embed build directive in ui/serve.go. Vite writes to ui/build.
	pushd ui > /dev/null || die
	enpm run build || die "ui build failed"
	popd > /dev/null || die

	# Upstream derives the version from git, which does not work from a release
	# tarball, so pass it in. mode=prod disables the development UI proxy.
	ego build -ldflags "-X main.version=v${PV} -X main.mode=prod" -o screego .
}

src_test() {
	ego test ./...
}

src_install() {
	dobin screego
	einstalldocs
}
