# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit acct-user

DESCRIPTION="User for www-apps/anything-llm"
ACCT_USER_ID=606
ACCT_USER_GROUPS=( anything-llm )
ACCT_USER_HOME=/var/lib/anything-llm
ACCT_USER_HOME_PERMS=0750

acct-user_add_deps
