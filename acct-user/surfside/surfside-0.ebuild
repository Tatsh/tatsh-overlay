# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit acct-user

DESCRIPTION="User for www-apps/surfside and www-apps/surfside-frontend-bin"
ACCT_USER_ID=622
ACCT_USER_GROUPS=( surfside )
ACCT_USER_HOME=/var/lib/surfside

acct-user_add_deps
