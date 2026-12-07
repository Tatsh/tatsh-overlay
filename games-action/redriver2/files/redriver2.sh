#!/bin/sh
# REDRIVER2 reads config.ini and DRIVER2/ from the working directory. Run it
# from a per-user copy of the shipped data; the Driver 2 CD files go into
# DRIVER2/ there.
dir="${XDG_DATA_HOME:-${HOME}/.local/share}/redriver2"
mkdir -p "${dir}" || exit 1
cp -Rn /usr/share/redriver2/data/. "${dir}/" || exit 1
cd "${dir}" || exit 1
exec @BINDIR@/REDRIVER2 "$@"
