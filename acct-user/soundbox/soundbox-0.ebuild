# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit acct-user

DESCRIPTION="User for media-sound/soundbox"
ACCT_USER_ID=608
# video and render give the model engines access to the GPU.
ACCT_USER_GROUPS=( soundbox video render )
ACCT_USER_HOME=/var/lib/soundbox
ACCT_USER_HOME_PERMS=0750

acct-user_add_deps
