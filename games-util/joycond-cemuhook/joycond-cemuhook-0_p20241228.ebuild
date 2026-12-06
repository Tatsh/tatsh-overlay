# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1

SHA="fc2f29e22640b6615a32941cbdc03d41e3ee6f26"

DESCRIPTION="Support for cemuhook's UDP protocol for joycond devices"
HOMEPAGE="https://github.com/joaorb64/joycond-cemuhook"
SRC_URI="https://github.com/joaorb64/${PN}/archive/${SHA}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${SHA}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-python/dbus-python[${PYTHON_USEDEP}]
	dev-python/evdev[${PYTHON_USEDEP}]
	dev-python/pygobject[${PYTHON_USEDEP}]
	dev-python/pygobject-stubs[${PYTHON_USEDEP}]
	dev-python/pyudev[${PYTHON_USEDEP}]
	dev-python/termcolor[${PYTHON_USEDEP}]
"

python_prepare_all() {
	# Upstream resolves the version from git tags via setuptools-git-versioning,
	# which is unavailable and cannot work from a tarball without a .git dir.
	sed -i 's/^dynamic = \["version"\]/version = "0"/' pyproject.toml || die
	sed -i '/\[tool.setuptools-git-versioning\]/,+1d' pyproject.toml || die
	sed -i 's/"setuptools-git-versioning<2",//' pyproject.toml || die
	distutils-r1_python_prepare_all
}
