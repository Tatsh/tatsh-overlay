# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )

inherit multiprocessing python-single-r1

MY_COMMIT="3ceaecdff695f62179226a5053a2b821ac4151c3"

DESCRIPTION="Cycle-accurate NES emulator in Rattle that doubles as a formal semantics"
HOMEPAGE="https://github.com/mikolalysenko/ratnes"
SRC_URI="https://github.com/mikolalysenko/ratnes/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${MY_COMMIT}"

LICENSE="MIT"
SLOT="0"
# Rattle emits x86-64 code only.
KEYWORDS="-* ~amd64"
IUSE="test"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"
RESTRICT="!test? ( test )"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_impl_dep tk)
"
# tools/rattle-source.sh pins the Rattle commit this builds with.
BDEPEND="
	~dev-lang/rattle-bin-0_p20261217
	test? ( ${PYTHON_DEPS} )
"

# Rattle has its own backend and linker.
QA_FLAGS_IGNORED="usr/bin/ratnes"

PATCHES=( "${FILESDIR}/${PN}-lift-ldlibs.patch" )

ratnes_emake() {
	emake RATTLE="${BROOT}/usr/share/rattle" COMPILER="${BROOT}/usr/bin/rattle" OUT=build "$@"
}

src_compile() {
	# Proofs need Bazel (make check); this is upstream's unproved -O3 build.
	ratnes_emake fast
}

src_test() {
	ratnes_emake TESTFLAGS="-j $(makeopts_jobs)" test
}

src_install() {
	newbin build/ratnes-fast ratnes
	insinto /usr/share/ratnes/play
	doins tools/play/{index.html,play.py,serve_client.py}
	newbin - ratnes-play <<-EOF
	#!/bin/sh
	exec ${EPYTHON} "${EPREFIX}/usr/share/ratnes/play/play.py" "\$@"
	EOF
	dodoc README.md tools/play/README.md
	dodoc -r docs
}

pkg_postinst() {
	elog "This is an unproved build: upstream warns that only 'make check' (Bazel)"
	elog "checks the proofs, so treat ROMs from untrusted sources with care."
}
