# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Command-line client for Backblaze B2 cloud storage"
HOMEPAGE="https://github.com/Backblaze/B2_Command_Line_Tool https://pypi.org/project/b2/"
# The PyPI sdist lacks the tests.
SRC_URI="https://github.com/Backblaze/B2_Command_Line_Tool/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/B2_Command_Line_Tool-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/argcomplete-3.5.2[${PYTHON_USEDEP}]
	>=dev-python/arrow-1.0.2[${PYTHON_USEDEP}]
	>=dev-python/b2sdk-2.13.2[${PYTHON_USEDEP}]
	dev-python/certifi[${PYTHON_USEDEP}]
	>=dev-python/docutils-0.18.1[${PYTHON_USEDEP}]
	>=dev-python/platformdirs-3.11.0[${PYTHON_USEDEP}]
	>=dev-python/rst2ansi-0.1.5_p20260107[${PYTHON_USEDEP}]
	dev-python/tabulate[${PYTHON_USEDEP}]
	>=dev-python/tqdm-4.65.0[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/hatch-vcs[${PYTHON_USEDEP}]
	test? (
		dev-python/pexpect[${PYTHON_USEDEP}]
		dev-python/pyyaml[${PYTHON_USEDEP}]
	)
"

# Installs the CLI as backblaze-b2 (as Debian and Arch do): dev-build/b2
# owns /usr/bin/b2. Also drops pins on docutils, rst2ansi and tabulate,
# which work at the versions in the tree.
PATCHES=( "${FILESDIR}/${PN}-pyproject.patch" )

export SETUPTOOLS_SCM_PRETEND_VERSION=${PV}

src_test() {
	# The unit tests run per CLI generation; b2v4 is the latest stable one.
	# --cli comes from test/unit/conftest.py, which loads only for that path.
	local -x PYTEST_ADDOPTS="test/unit --cli b2v4"
	local -x GIT_AUTHOR_NAME=test GIT_COMMITTER_NAME=test
	local -x GIT_AUTHOR_EMAIL=test@example.com GIT_COMMITTER_EMAIL=test@example.com
	distutils-r1_src_test
}

EPYTEST_XDIST=1
EPYTEST_PLUGINS=()
# Release-workflow and sdkharness checks need a git checkout of the repository;
# the autocomplete cache tests re-import the CLI and break other tests' argparse
# classes in the same worker; install_autocomplete drives an interactive shell.
EPYTEST_IGNORE=(
	test/integration
	test/unit/test_release_workflow.py
	test/unit/_cli/test_autocomplete_cache.py
)
EPYTEST_DESELECT=(
	test/unit/console_tool/test_install_autocomplete.py
	test/unit/test_sdkharness_conformance.py::test_contract_points_to_tracked_executable
	test/unit/test_sdkharness_file_lifecycle.py::test_contract_rows_point_to_one_tracked_executable
	test/unit/test_sdkharness_health.py::test_contract_is_simulator_only_and_points_to_the_executable
	test/unit/test_sdkharness_resilience.py::test_contract_rows_point_to_one_tracked_executable
)
distutils_enable_tests pytest
