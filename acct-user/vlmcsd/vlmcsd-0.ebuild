# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit acct-user

DESCRIPTION="User for app-emulation/vlmcsd"
ACCT_USER_ID=620
ACCT_USER_GROUPS=( vlmcsd )

acct-user_add_deps
