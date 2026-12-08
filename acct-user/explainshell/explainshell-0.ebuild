# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit acct-user

DESCRIPTION="User for www-apps/explainshell"
ACCT_USER_ID=617
ACCT_USER_GROUPS=( explainshell )
ACCT_USER_HOME=/var/lib/explainshell
ACCT_USER_HOME_PERMS=0750

acct-user_add_deps
