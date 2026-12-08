# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit acct-user

DESCRIPTION="User for net-fs/callfs"
ACCT_USER_ID=613
ACCT_USER_GROUPS=( callfs )
ACCT_USER_HOME=/var/lib/callfs
ACCT_USER_HOME_PERMS=0750

acct-user_add_deps
