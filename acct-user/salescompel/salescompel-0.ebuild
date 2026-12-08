# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit acct-user

DESCRIPTION="User for www-apps/salescompel"
ACCT_USER_ID=615
ACCT_USER_GROUPS=( salescompel )
ACCT_USER_HOME=/var/lib/salescompel
ACCT_USER_HOME_PERMS=0750

acct-user_add_deps
