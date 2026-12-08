# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop fcaps go-module toolchain-funcs xdg

RNNOISE_COMMIT="1cbdbcf1283499bbb2230a6b0f126eb9b236defd"
RINGBUF_COMMIT="2037560fb90dea5d2538611d983964d790bdbac2"

DESCRIPTION="Real-time microphone noise suppression"
HOMEPAGE="https://github.com/noisetorch/NoiseTorch"
# The tag archive ships vendor/ but not the two C submodules.
SRC_URI="https://github.com/noisetorch/NoiseTorch/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/noisetorch/rnnoise/archive/${RNNOISE_COMMIT}.tar.gz
		-> ${PN}-rnnoise-${RNNOISE_COMMIT}.tar.gz
	https://github.com/noisetorch/c-ringbuf/archive/${RINGBUF_COMMIT}.tar.gz
		-> ${PN}-c-ringbuf-${RINGBUF_COMMIT}.tar.gz"
S="${WORKDIR}/NoiseTorch-${PV}"

# GPL-3 with an additional trademark term; rnnoise is BSD, c-ringbuf CC0-1.0
LICENSE="GPL-3 BSD CC0-1.0"
# vendored modules
LICENSE+=" BSD-2 || ( FTL GPL-2+ ) MIT MPL-2.0 WTFPL-2"
SLOT="0"
KEYWORDS="~amd64"

# X11 and the PulseAudio protocol are spoken in pure Go
RDEPEND="
	|| (
		media-sound/pulseaudio-daemon
		media-video/pipewire[sound-server]
	)
"

# Loads the noise-suppressing LADSPA filter into PulseAudio, which needs a
# raised RLIMIT_MEMLOCK; without the capability it runs pkexec on itself.
FILECAPS=( cap_sys_resource usr/bin/noisetorch )

src_unpack() {
	go-module_src_unpack
	rmdir "${S}"/c/{rnnoise,c-ringbuf} || die
	mv "${WORKDIR}/rnnoise-${RNNOISE_COMMIT}" "${S}/c/rnnoise" || die
	mv "${WORKDIR}/c-ringbuf-${RINGBUF_COMMIT}" "${S}/c/c-ringbuf" || die
}

src_compile() {
	# c/ladspa/Makefile hard-codes -Werror -O2; build the filter with the
	# user's flags instead. The binary embeds it with go:embed.
	pushd c/ladspa >/dev/null || die
	local f objs=()
	for f in ../c-ringbuf/ringbuf.c ../rnnoise/src/*.c module.c; do
		# shellcheck disable=SC2086
		"$(tc-getCC)" ${CFLAGS} -fPIC -I ../rnnoise/include -c "${f}" -o "$(basename "${f%.c}").o" || die
		objs+=( "$(basename "${f%.c}").o" )
	done
	# shellcheck disable=SC2086
	"$(tc-getCC)" ${CFLAGS} ${LDFLAGS} -shared -Wl,--version-script=export.txt \
		-o rnnoise_ladspa.so "${objs[@]}" -lm || die
	popd >/dev/null || die

	ego generate
	ego build -ldflags "-X main.version=v${PV} -X main.distribution=gentoo" -o "${PN}"
}

src_install() {
	dobin "${PN}"
	doicon -s 256 assets/icon/noisetorch.png
	domenu assets/noisetorch.desktop
	einstalldocs
}

pkg_postinst() {
	fcaps_pkg_postinst
	xdg_pkg_postinst
}
