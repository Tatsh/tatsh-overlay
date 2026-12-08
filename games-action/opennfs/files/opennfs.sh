#!/bin/sh
# OpenNFS reads ../resources (shipped data plus the game folders, e.g. NFS_3)
# and ../shaders relative to its working directory: run it from a per-user
# tree whose resources/ links the shipped entries next to the user's games.
dir="${XDG_DATA_HOME:-${HOME}/.local/share}/opennfs"
mkdir -p "${dir}/bin" "${dir}/resources" || exit 1
ln -sfn /usr/share/opennfs/shaders "${dir}/shaders" || exit 1
for entry in /usr/share/opennfs/resources/*; do
	ln -sfn "${entry}" "${dir}/resources/${entry##*/}" || exit 1
done
cd "${dir}/bin" || exit 1
exec @LIBDIR@/OpenNFS "$@"
