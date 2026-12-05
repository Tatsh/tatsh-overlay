# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo toolchain-funcs

DESCRIPTION="SQLite extension adding a jq() function for querying JSON with jq programs"
HOMEPAGE="https://github.com/Florents-Tselai/liteJQ"
SRC_URI="https://github.com/Florents-Tselai/liteJQ/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/liteJQ-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

DEPEND="app-misc/jq:=
	dev-db/sqlite:3"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig
	test? ( dev-db/sqlite:3[readline] )"

src_compile() {
	# shellcheck disable=SC2046,SC2086
	edo "$(tc-getCC)" ${CFLAGS} ${LDFLAGS} -shared -fPIC -o litejq.so litejq.c \
		$($(tc-getPKG_CONFIG) --cflags --libs sqlite3 libjq)
}

src_test() {
	local t
	mkdir -p tests/output || die
	for t in basic complex; do
		sqlite3 :memory: < "tests/${t}.sql" > "tests/output/${t}.sql" || die "${t} failed"
		diff -u "tests/expected/${t}.sql" "tests/output/${t}.sql" || die "${t} differs"
	done
}

src_install() {
	# Loaded with ".load /usr/lib64/litejq" (or load_extension()).
	exeinto "/usr/$(get_libdir)"
	doexe litejq.so
	dodoc README.md
}
