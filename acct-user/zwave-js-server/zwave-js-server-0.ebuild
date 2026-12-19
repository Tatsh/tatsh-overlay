# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit acct-user

DESCRIPTION="User for app-misc/zwave-js-server"
ACCT_USER_ID=621
# dialout: the Z-Wave USB controller (/dev/ttyACM*)
ACCT_USER_GROUPS=( zwave-js-server dialout )

acct-user_add_deps
