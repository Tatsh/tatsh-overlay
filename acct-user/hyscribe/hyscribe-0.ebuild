# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit acct-user

DESCRIPTION="User for www-apps/hyscribe"
ACCT_USER_ID=610
ACCT_USER_GROUPS=( hyscribe )
ACCT_USER_HOME=/var/lib/hyscribe
ACCT_USER_HOME_PERMS=0750

acct-user_add_deps
