# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=standalone
LLVM_COMPAT=( 22 )
PYPI_PN="PyMuPDF"
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 llvm-r2 pypi

# PyMuPDF pins its MuPDF release in setup.py (version_mupdf).
MUPDF_PV="1.28.6"
MUPDF_P="mupdf-${MUPDF_PV}-source"

DESCRIPTION="Python bindings for the MuPDF PDF, XPS and e-book renderer"
HOMEPAGE="https://pymupdf.readthedocs.io/ https://github.com/pymupdf/PyMuPDF"
SRC_URI="$(pypi_sdist_url --no-normalize "${PN}")
	https://mupdf.com/downloads/archive/${MUPDF_P}.tar.gz"
S="${WORKDIR}/${P}"

LICENSE="AGPL-3"
SLOT="0"
KEYWORDS="~amd64"

# PyMuPDF needs the C++ and SWIG bindings that MuPDF generates for itself, and
# app-text/mupdf does not build them, so this builds a private copy of the
# MuPDF release it requires. Third-party libraries come from the system, apart
# from lcms2, which MuPDF has forked.
DEPEND="
	app-arch/brotli:=
	dev-lang/mujs:=
	dev-libs/gumbo:=
	dev-libs/openssl:0=
	media-libs/freetype:2
	media-libs/harfbuzz:=[truetype]
	media-libs/jbig2dec:=
	media-libs/libjpeg-turbo:0=
	media-libs/openjpeg:2=
	media-libs/zxing-cpp:=
	virtual/zlib:=
"
RDEPEND="${DEPEND}"
# shellcheck disable=SC2016
BDEPEND="
	dev-lang/swig
	dev-python/clang[${PYTHON_USEDEP}]
	dev-python/pipcl[${PYTHON_USEDEP}]
	virtual/pkgconfig
	$(llvm_gen_dep 'llvm-core/clang:${LLVM_SLOT}')
	test? (
		dev-python/fonttools[${PYTHON_USEDEP}]
		dev-python/pillow[${PYTHON_USEDEP}]
		dev-python/psutil[${PYTHON_USEDEP}]
	)
"

EPYTEST_PLUGINS=()
EPYTEST_IGNORE=(
	# Lint, spelling and type checks of the source tree.
	tests/test_codespell.py
	tests/test_flake8.py
	tests/test_pylint.py
	tests/test_typing.py
	# Builds release wheels.
	tests/test_release.py
	# MuPDF is built without Tesseract.
	tests/test_tesseract.py
)
EPYTEST_DESELECT=(
	# Download test files.
	tests/test_font.py::test_4457
	tests/test_general.py::test_4533
	tests/test_general.py::test_4702
	tests/test_pixmap.py::test_4445
	# Use fonts from pymupdf-fonts, which is not packaged.
	tests/test_font.py::test_fontarchive
	tests/test_general.py::test_subset_fonts
	# Needs a git checkout.
	tests/test_general.py::test_open2
	# Runs pytest in a child process, which inherits this test environment.
	tests/test_general.py::test_4392
	# Compares with reference images from docs/, which the sdist does not include.
	tests/test_spikes.py::test_spikes
	# Exact renderings and barcode text that differ when MuPDF uses the system
	# third-party libraries; they pass with MuPDF's bundled copies.
	tests/test_barcode.py::test_barcode
	tests/test_pixmap.py::test_3050
	tests/test_pixmap.py::test_3854
	tests/test_pixmap.py::test_5001
	tests/test_pixmap.py::test_color_count
	tests/test_textextract.py::test_4180
)

src_prepare() {
	pushd "${WORKDIR}/${MUPDF_P}" >/dev/null || die
	eapply "${FILESDIR}/${PN}-mupdf-system-zxing-cpp.patch"
	eapply "${FILESDIR}/${PN}-mupdf-libclang-22.patch"
	# The wrapper otherwise re-runs itself in a new venv, without system
	# packages, and installs what it needs there with pip.
	sed -i -e '/^autovenv\.enter()$/d' scripts/wrap/__main__.py || die
	grep -q '^autovenv\.enter()' scripts/wrap/__main__.py && die "failed to disable the venv"
	# Use the user's flags instead of the optimisation and stripping that
	# release builds add, for both MuPDF and its C++ bindings.
	# shellcheck disable=SC2016
	sed -i -e '/^else ifeq ($(build),release)$/,+2{s/-pipe -O2 -DNDEBUG/-DNDEBUG/;s/ -Wl,-s//}' \
		Makerules || die
	# shellcheck disable=SC2016
	sed -n '/^else ifeq ($(build),release)$/,+2p' Makerules | grep -q -- '-O2\|-Wl,-s' &&
		die "failed to remove the release build flags"
	sed -i -e "s/self.cpp_flags = '-O2 -DNDEBUG'/self.cpp_flags = '-DNDEBUG ' + os.environ.get('CXXFLAGS', '')/" \
		scripts/wrap/state.py || die
	# libclang does not find its own headers without the resource directory.
	sed -i -e "s|^\(\s*\)'-D', 'FZ_FUNCTION=',|&\n\1'-resource-dir', '${BROOT}/usr/lib/clang/${LLVM_SLOT}',|" \
		scripts/wrap/cpp.py || die
	grep -q -- "-resource-dir" scripts/wrap/cpp.py || die "failed to add the libclang resource directory"
	popd >/dev/null || die

	eapply "${FILESDIR}/${PN}-dist-name.patch"

	# The test configuration installs its own requirements with pip.
	sed -i -e 's/^install_required_packages()$/pass/' tests/conftest.py || die

	distutils-r1_src_prepare
}

python_compile() {
	local -x LD_LIBRARY_PATH
	LD_LIBRARY_PATH="$(get_llvm_prefix)/$(get_libdir)"
	local -x PYMUPDF_SETUP_MUPDF_BUILD="${WORKDIR}/${MUPDF_P}"
	local -x PYMUPDF_SETUP_MUPDF_TESSERACT=0
	local -x PYMUPDF_SETUP_PY_LIMITED_API=0
	local -x USE_SYSTEM_LIBS=yes USE_SYSTEM_GLUT=no USE_SYSTEM_MUJS=yes
	distutils-r1_python_compile
}

distutils_enable_tests pytest
