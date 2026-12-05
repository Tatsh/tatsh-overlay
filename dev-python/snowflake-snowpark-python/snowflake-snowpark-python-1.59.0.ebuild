# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Snowflake Snowpark for Python"
HOMEPAGE="https://github.com/snowflakedb/snowpark-python https://pypi.org/project/snowflake-snowpark-python/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=">=dev-python/cloudpickle-1.6.0[${PYTHON_USEDEP}]
	>=dev-python/protobuf-5.29.0[${PYTHON_USEDEP}]
	dev-python/python-dateutil[${PYTHON_USEDEP}]
	dev-python/pyyaml[${PYTHON_USEDEP}]
	>=dev-python/snowflake-connector-python-3.17.0[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.1.0[${PYTHON_USEDEP}]
	dev-python/tzlocal[${PYTHON_USEDEP}]"

src_prepare() {
	distutils-r1_src_prepare
	# Use the protobuf code shipped in the sdist (made by protoc 21.1, which
	# current protobuf still loads) instead of requiring protoc and
	# protoc-gen-mypy to regenerate it.
	sed -e 's/^if protoc is None:$/if False:/' -e 's/^if protoc_gen_mypy is None:$/if False:/' \
		-i setup.py || die
	touch src/snowflake/snowpark/_internal/proto/generated/ast_pb2.* || die
	# Upper bounds older than ::gentoo.
	sed -e 's/,<=3.1.2,/,/' -e 's/, <6.34;/;/' -e 's/,<6.34;/;/' -i setup.py || die
}
