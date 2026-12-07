# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DOTNET_PKG_COMPAT=10.0

inherit desktop dotnet-pkg-base xdg

DESCRIPTION="Editor for StepMania and ITGmania charts"
HOMEPAGE="https://github.com/PerryAsleep/GrooveAuthor"
SRC_URI="https://github.com/PerryAsleep/GrooveAuthor/releases/download/v${PV}/GrooveAuthor-v${PV}-linux-x64.tar.gz
	-> ${P}.tar.gz"
S="${WORKDIR}/grooveauthor"

# Prebuilt: the source needs a MonoGame fork whose own submodules carry native
# libraries for every platform, and the audio library (FMOD) is proprietary
# either way.
LICENSE="MIT FMOD"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="bindist mirror strip"

RDEPEND="
	media-libs/libsdl2[video]
	media-libs/openal
	x11-libs/gtk+:3
"

QA_PREBUILT="usr/lib*/grooveauthor/*"

src_prepare() {
	default
	# Windows and macOS files, and the bundled SDL2 and OpenAL (system ones
	# are used instead).
	rm -r x64 ./*.pdb || die
	sed -i "s|/opt/grooveauthor|${EPREFIX}/usr/$(get_libdir)/grooveauthor|; s|^Icon=.*|Icon=grooveauthor|; s|^Exec=.*|Exec=grooveauthor|; s|^TryExec=.*|TryExec=grooveauthor|" \
		GrooveAuthor.desktop || die
}

src_install() {
	local dir
	dir="/usr/$(get_libdir)/grooveauthor"
	insinto "${dir}"
	doins -r .
	fperms +x "${dir}/GrooveAuthor"
	dotnet-pkg-base_dolauncher "${dir}/GrooveAuthor" grooveauthor
	newicon -s scalable Icon.svg grooveauthor.svg
	domenu GrooveAuthor.desktop
}
