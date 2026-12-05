# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

DESCRIPTION="Markdown to PDF renderer based on PyMuPDF"
HOMEPAGE="https://github.com/vb64/markdown-pdf"
SRC_URI="https://github.com/vb64/${PN}/archive/refs/tags/v.${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-v.${PV}"

LICENSE="AGPL-3"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/markdown-it-py-4.0.0[${PYTHON_USEDEP}]
	dev-python/plantuml[${PYTHON_USEDEP}]
	>=dev-python/pymupdf-1.25.3[${PYTHON_USEDEP}]
	>=dev-python/requests-2.32.5[${PYTHON_USEDEP}]
	dev-python/six[${PYTHON_USEDEP}]
"

EPYTEST_PLUGINS=()

src_test() {
	# Tests marked external render diagrams on PlantUML and Mermaid servers.
	local -x PYTEST_ADDOPTS="-m 'not external'"
	distutils-r1_src_test
}

distutils_enable_tests pytest
