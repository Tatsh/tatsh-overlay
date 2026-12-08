# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit acct-user

DESCRIPTION="User for www-apps/zeroauthy"
ACCT_USER_ID=614
ACCT_USER_GROUPS=( zeroauthy )
ACCT_USER_HOME=/var/lib/zeroauthy
ACCT_USER_HOME_PERMS=0750

acct-user_add_deps
