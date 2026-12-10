# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit acct-user

DESCRIPTION="User for net-misc/tinyice"
ACCT_USER_ID=618
ACCT_USER_GROUPS=( tinyice )
ACCT_USER_HOME=/var/lib/tinyice

acct-user_add_deps
