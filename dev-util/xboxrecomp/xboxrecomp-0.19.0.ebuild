# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8
PYTHON_COMPAT=( python3_{11..14} )
inherit cmake optfeature python-single-r1

DESCRIPTION="Static recompilation toolkit for original Xbox games"
HOMEPAGE="https://github.com/sp00nznet/xboxrecomp"
SRC_URI="https://github.com/sp00nznet/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"
RESTRICT="!test? ( test )"

# Games build the runtime from the installed tree, so its libraries are runtime deps too.
DEPEND="dev-libs/openssl:=
	media-libs/libepoxy
	media-libs/libsdl2"
# shellcheck disable=SC2016
RDEPEND="${DEPEND}
	${PYTHON_DEPS}
	$(python_gen_cond_dep 'dev-libs/capstone[python,${PYTHON_USEDEP}]')"
# shellcheck disable=SC2016
BDEPEND="virtual/pkgconfig
	test? ( $(python_gen_cond_dep '
		dev-libs/capstone[python,${PYTHON_USEDEP}]
		dev-python/pytest[${PYTHON_USEDEP}]
	')
		dev-vcs/git
	)"

src_configure() {
	local mycmakeargs=( -DXBOXRECOMP_BUILD_TESTS="$(usex test)" )
	cmake_src_configure
}

src_test() {
	cmake_src_test
	# tools/test_new_game.py commits to scratch git repos.
	local -x GIT_AUTHOR_EMAIL=portage@localhost GIT_AUTHOR_NAME=portage
	local -x GIT_COMMITTER_EMAIL=portage@localhost GIT_COMMITTER_NAME=portage
	local -x GIT_CONFIG_GLOBAL=/dev/null
	epytest tools
}

src_install() {
	insinto "/usr/share/${PN}"
	doins -r CMakeLists.txt include src templates tools
	python_optimize "${ED}/usr/share/${PN}/tools"
	# The tools are a package named "tools", run as python -m tools.<name>; keep it out of site-packages.
	cat > "${T}/${PN}" <<-EOS || die
	#!/bin/sh
	[ -n "\$1" ] || { echo "usage: ${PN} <tool> [args...]" >&2; exit 2; }
	tool=\$1
	shift
	PYTHONPATH="${EPREFIX}/usr/share/${PN}\${PYTHONPATH:+:\${PYTHONPATH}}" exec ${EPYTHON} -m "tools.\${tool}" "\$@"
	EOS
	dobin "${T}/${PN}"
	einstalldocs
	dodoc -r docs
}

pkg_postinst() {
	optfeature "x86 emulation in the diff runner" "dev-util/unicorn[python]"
	optfeature "the fusion tool" "dev-python/numpy dev-python/pefile"
}
