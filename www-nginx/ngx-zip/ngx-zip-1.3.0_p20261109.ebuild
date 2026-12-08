# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit nginx-module

# Past the 1.3.0 tag; no newer release is cut. This is the commit RomM uses.
MY_COMMIT="a17f1c12b5726fed0504ce30cefce476a0ef5da5"

DESCRIPTION="NGINX module to assemble ZIP archives on the fly from upstream files"
HOMEPAGE="https://github.com/evanmiller/mod_zip"
SRC_URI="https://github.com/evanmiller/mod_zip/archive/${MY_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/mod_zip-${MY_COMMIT}"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

# The test suite is a set of Perl scripts run against a live nginx.
RESTRICT="test"
