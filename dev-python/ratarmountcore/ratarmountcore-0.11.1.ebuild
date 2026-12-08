# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 optfeature

DESCRIPTION="Random access to (compressed) archives through a SQLite index"
HOMEPAGE="https://github.com/mxmlnkn/ratarmount https://pypi.org/project/ratarmountcore/"
# The PyPI sdist lacks the test helpers and the sample archives.
SRC_URI="https://github.com/mxmlnkn/ratarmount/archive/refs/tags/core-v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/ratarmount-core-v${PV}/core"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="
	test? (
		dev-python/indexed-gzip[${PYTHON_USEDEP}]
		dev-python/libarchive-c[${PYTHON_USEDEP}]
		dev-python/pypdf[${PYTHON_USEDEP}]
		dev-python/rarfile[${PYTHON_USEDEP}]
		dev-python/zstandard[${PYTHON_USEDEP}]
	)
"

pkg_postinst() {
	optfeature "seekable gzip archives" dev-python/indexed-gzip
	optfeature "libarchive formats (7z, cpio, ISO and more)" dev-python/libarchive-c
	optfeature "PDF attachments" dev-python/pypdf
	optfeature "RAR archives" dev-python/rarfile
	optfeature "remote file systems" dev-python/fsspec
	optfeature "seekable xz archives" dev-python/python-xz
	optfeature "zstandard archives" dev-python/zstandard
	elog "bzip2 archives and compressed SQLAR entries need rapidgzip, which is not"
	elog "packaged; use the libarchive backend for bzip2 instead."
}

EPYTEST_PLUGINS=()
# Imports rapidgzip, which is not packaged.
EPYTEST_IGNORE=( tests/test_SQLiteIndexedTar.py )
EPYTEST_DESELECT=(
	# bzip2 and compressed SQLAR entries are only read through rapidgzip
	"tests/test_SQLARMountSource.py::TestSQLARMountSource::test_password[None-nested-tar-compressed.sqlar]"
	"tests/test_SQLARMountSource.py::TestSQLARMountSource::test_password[passwords1-nested-tar-compressed.sqlar]"
	"tests/test_SQLARMountSource.py::TestSQLARMountSource::test_password[passwords2-nested-tar-compressed.sqlar]"
	tests/test_SubvolumesMountSource.py::TestSubvolumesMountSource::test_unite_two_archives
	tests/test_SubvolumesMountSource.py::TestSubvolumesMountSource::test_unite_folder_and_archive_and_update_folder
	tests/test_SubvolumesMountSource.py::TestSubvolumesMountSource::test_simple_mount
	tests/test_UnionMountSource.py::TestUnionMountSource::test_unite_one_archive
	tests/test_UnionMountSource.py::TestUnionMountSource::test_unite_two_archives
	tests/test_UnionMountSource.py::TestUnionMountSource::test_unite_folder_and_archive_and_update_folder
	"tests/test_factory.py::TestOpenMountSource::test_chimera_file[str]"
	"tests/test_factory.py::TestOpenMountSource::test_chimera_file[Path]"
	# needs the lrzip program
	"tests/test_LibarchiveMountSource.py::TestLibarchiveMountSource::test_stream_compressed[lrz]"
	# scans core/tests (the Python tests) instead of the sample archives
	tests/test_formats.py::test_format_detection
)
distutils_enable_tests pytest
