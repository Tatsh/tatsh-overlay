# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )

inherit python-single-r1

DESCRIPTION="ZFS snapshot management and replication with retention policies"
HOMEPAGE="https://github.com/hkbakke/zfssnap"
SRC_URI="https://github.com/hkbakke/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"
RESTRICT="!test? ( test )"

# shellcheck disable=SC2016
RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-python/packaging[${PYTHON_USEDEP}]
		dev-python/python-dateutil[${PYTHON_USEDEP}]
		dev-python/pyyaml[${PYTHON_USEDEP}]
	')
	sys-fs/zfs
"
# shellcheck disable=SC2016
BDEPEND="
	test? (
		${RDEPEND}
		$(python_gen_cond_dep 'dev-python/pytest[${PYTHON_USEDEP}]')
	)
"

# distutils.version is gone since Python 3.12.
PATCHES=( "${FILESDIR}/${PN}-packaging-version.patch" )

src_test() {
	local -x PYTHONPATH="${S}/src"
	epytest tests
}

src_install() {
	python_newscript src/zfssnap.py zfssnap
	insinto /etc/zfssnap
	newins src/zfssnap.yml.example zfssnap.yml.example
	einstalldocs
}
