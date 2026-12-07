#!/bin/sh
# EmuHawk writes its configuration, saves and firmware next to EmuHawk.exe,
# so run it from a per-user tree of symbolic links to the installation. The
# tree is refreshed when the installed version changes; files EmuHawk created
# there are kept.
src=@INSTALL_DIR@
dst="${XDG_DATA_HOME:-${HOME}/.local/share}/bizhawk"
version=@PV@
if [ "$(cat "${dst}/.installed-version" 2>/dev/null)" != "${version}" ]; then
	mkdir -p "${dst}" || exit 1
	cp -rsf "${src}/." "${dst}/" || exit 1
	echo "${version}" > "${dst}/.installed-version"
fi
cd "${dst}" || exit 1
export LD_LIBRARY_PATH="${dst}/dll:${dst}${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}"
export MONO_CRASH_NOFILE=1
export MONO_WINFORMS_XIM_STYLE=disabled
exec mono EmuHawk.exe "$@"
