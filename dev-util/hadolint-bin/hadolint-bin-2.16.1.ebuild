# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Dockerfile linter that validates inline shell with ShellCheck"
HOMEPAGE="https://github.com/hadolint/hadolint"
SRC_URI="https://github.com/hadolint/hadolint/releases/download/v${PV}/hadolint-linux-x86_64 -> ${P}-x86_64"
S="${WORKDIR}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="strip"

QA_PREBUILT="usr/bin/hadolint"

src_install() {
	newbin "${DISTDIR}/${A}" hadolint
}
