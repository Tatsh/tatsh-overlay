# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit acct-user

DESCRIPTION="User for media-video/go2rtc"
ACCT_USER_ID=623
# video: V4L2 cameras.
ACCT_USER_GROUPS=( go2rtc video )

acct-user_add_deps
