# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

JAVA_PKG_IUSE="doc source"

inherit desktop java-pkg-2 java-pkg-simple

MY_TAG="biv.${PV}.class-21"

DESCRIPTION="Viewer for the internals of .class, .dex, ELF, ZIP, PDF and image files"
HOMEPAGE="https://github.com/amosshi/binaryinternals"
SRC_URI="https://github.com/amosshi/${PN}/archive/refs/tags/${MY_TAG}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${MY_TAG}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-java/findbugs-annotations:0
	>=virtual/jdk-17:*
"
RDEPEND=">=virtual/jre-17:*"

JAVA_SRC_DIR=(
	CommonLib/src/main/java
	FormatBMP/src/main/java
	FormatCLASS/src/main/java
	FormatDEX/src/main/java
	FormatELF/src/main/java
	FormatJPEG/src/main/java
	FormatPDF/src/main/java
	FormatPNG/src/main/java
	FormatZIP/src/main/java
	BinaryInternalsViewer/src/main/java
)
JAVA_RESOURCE_DIRS=(
	CommonLib/src/main/resources
	FormatCLASS/src/main/resources
	FormatDEX/src/main/resources
	FormatJPEG/src/main/resources
	FormatPDF/src/main/resources
	FormatZIP/src/main/resources
)
# @SuppressFBWarnings, needed only at compile time
JAVA_CLASSPATH_EXTRA="findbugs-annotations"
JAVA_MAIN_CLASS="org.binaryinternals.app.Main"
JAVA_LAUNCHER_FILENAME="${PN}"

src_prepare() {
	java-pkg-2_src_prepare
	# All modules compile into one jar on the classpath; none of them declares
	# or uses services.
	rm ./*/src/main/java/module-info.java || die
}

src_install() {
	java-pkg-simple_src_install
	make_desktop_entry "${PN}" "Binary Internals Viewer" "" "Development;"
	einstalldocs
}
