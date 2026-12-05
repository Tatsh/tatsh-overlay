# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=uv-build
PYTHON_COMPAT=( python3_{11..15} )

inherit distutils-r1 pypi

DESCRIPTION="Cross-platform Bluetooth Low Energy client"
HOMEPAGE="https://github.com/hbldh/bleak https://pypi.org/project/bleak/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# shellcheck disable=SC2016
RDEPEND="
	>=dev-python/dbus-fast-1.83.0[${PYTHON_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/typing-extensions-4.7.0[${PYTHON_USEDEP}]
	' python3_11)
"

src_prepare() {
	# Upstream caps the build backend below the versions in ::gentoo.
	sed -i -e 's/"uv_build>=0.10.9,<0.11.0"/"uv_build>=0.10.9"/' pyproject.toml || die
	distutils-r1_src_prepare
}
