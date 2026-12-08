# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop java-pkg-2

DESCRIPTION="Java ME 8 virtual machine and J2ME emulator (standalone build)"
HOMEPAGE="https://squirreljme.cc/ https://github.com/SquirrelJME/SquirrelJME"
# Built from trunk a785b8c9c6c592a70bde60a134accdbd966f7e7b with
# ./gradlew :emulators:standalone:shadowJar; upstream publishes no current
# binaries and the Gradle build resolves plugins from Maven at build time.
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/${P}.jar"
S="${WORKDIR}"

LICENSE="MPL-2.0"
SLOT="0"
KEYWORDS="~amd64"

# The jar unpacks its JNI natives (GTK 2 UI, OSS audio) at run time.
RDEPEND="
	>=virtual/jre-1.8:*
	x11-libs/gtk+:2
"

QA_PREBUILT="*"

src_unpack() {
	:
}

src_install() {
	java-pkg_newjar "${DISTDIR}/${P}.jar" squirreljme.jar
	java-pkg_dolauncher squirreljme --jar squirreljme.jar
	make_desktop_entry squirreljme SquirrelJME "" "Game;Emulator;"
}
