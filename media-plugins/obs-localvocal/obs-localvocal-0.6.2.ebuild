# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="OBS plugin for local speech recognition, captioning and translation"
HOMEPAGE="https://github.com/royshil/obs-localvocal"
SRC_URI="https://github.com/royshil/obs-localvocal/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

# GPL-2 plugin; bundled Whisper tiny.en and Silero VAD models are MIT
LICENSE="GPL-2 MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=app-accessibility/whisper-cpp-1.9.5
	dev-libs/icu:=
	dev-qt/qtbase:6[gui,widgets]
	media-video/obs-studio
	net-misc/curl
	sci-libs/onnxruntime
	sci-ml/ctranslate2
	sci-ml/sentencepiece
"
# only required by a find_package(BLAS) check; nothing links it
DEPEND="${RDEPEND}
	sci-libs/openblas
"

PATCHES=( "${FILESDIR}/${PN}-system-whisper.patch" )

src_configure() {
	# also read directly from the environment by the CPack defaults
	local -x ACCELERATION=generic
	local mycmakeargs=(
		-DCMAKE_COMPILE_WARNING_AS_ERROR=OFF
		# guru whisper-cpp installs its libraries outside the default search path
		-DCMAKE_INSTALL_RPATH="${EPREFIX}/usr/$(get_libdir)/whisper.cpp"
		-DENABLE_WEBVTT=OFF
		# CMakeLists.txt appends the onnxruntime subdirectory itself
		-DOnnxruntime_INCLUDE_DIR="${ESYSROOT}/usr/include"
		-DUSE_SYSTEM_CTRANSLATE2=ON
		-DUSE_SYSTEM_CURL=ON
		-DUSE_SYSTEM_ICU=ON
		-DUSE_SYSTEM_ONNXRUNTIME=ON
		-DUSE_SYSTEM_SENTENCEPIECE=ON
		-DUSE_SYSTEM_WHISPERCPP=ON
	)
	cmake_src_configure
}
