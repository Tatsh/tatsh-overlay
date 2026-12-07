#!/bin/sh
# The game module is compiled on first run; use the installed decomp and the
# system zig instead of downloading them.
: "${PW64_DECOMP_DIR:=/usr/share/birdman64/decomp}"
if [ -z "${PW64_ZIG}" ]; then
	for PW64_ZIG in /usr/bin/zig-0.16.* /usr/bin/zig-bin-0.16.*; do
		[ -x "${PW64_ZIG}" ] && break
	done
fi
export PW64_DECOMP_DIR PW64_ZIG
exec /usr/libexec/birdman64/birdman64 "$@"
