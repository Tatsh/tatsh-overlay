# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo toolchain-funcs

NODE_ADDON_API_PV="6.1.0"

DESCRIPTION="Node.js binding of ONNX Runtime, built against the system library"
HOMEPAGE="https://onnxruntime.ai/ https://github.com/microsoft/onnxruntime"
# GitHub no longer serves the repository.
SRC_URI="https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/onnxruntime-${PV}.tar.gz
	https://registry.npmjs.org/${PN}/-/${P}.tgz
	https://registry.npmjs.org/onnxruntime-common/-/onnxruntime-common-${PV}.tgz
	https://registry.npmjs.org/node-addon-api/-/node-addon-api-${NODE_ADDON_API_PV}.tgz"
S="${WORKDIR}/onnxruntime-${PV}/js/node"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# The binding links symbols versioned with the exact library version.
DEPEND="=sci-libs/onnxruntime-${PV}*
	net-libs/nodejs"
RDEPEND="${DEPEND}"

src_unpack() {
	# Only the binding sources of the full tree are needed.
	edo tar -xf "${DISTDIR}/onnxruntime-${PV}.tar.gz" "onnxruntime-${PV}/js/node/src"
	local p
	for p in ${PN}:${P} common:onnxruntime-common-${PV} addon-api:node-addon-api-${NODE_ADDON_API_PV}; do
		mkdir "${WORKDIR}/${p%%:*}" || die
		tar -xf "${DISTDIR}/${p#*:}.tgz" -C "${WORKDIR}/${p%%:*}" --strip-components 1 || die
	done
}

src_compile() {
	# What the CMake project (driven by cmake-js) builds for the CPU provider.
	local f
	for f in src/*.cc; do
		# shellcheck disable=SC2086
		edo "$(tc-getCXX)" ${CXXFLAGS} -std=c++20 -fPIC -DNAPI_VERSION=6 -DORT_API_MANUAL_INIT \
			-I"${ESYSROOT}/usr/include/node" -I"${ESYSROOT}/usr/include/onnxruntime" \
			-I"${WORKDIR}/addon-api" -c "${f}" -o "${f%.cc}.o"
	done
	# shellcheck disable=SC2086
	edo "$(tc-getCXX)" ${CXXFLAGS} ${LDFLAGS} -shared -o onnxruntime_binding.node src/*.o -lonnxruntime
}

src_install() {
	local dir
	dir="/usr/$(get_libdir)/node_modules/${PN}"
	insinto "${dir}"
	doins -r "${WORKDIR}/${PN}"/{dist,package.json}
	exeinto "${dir}/bin/napi-v6/linux/x64"
	doexe onnxruntime_binding.node
	# Its only runtime dependency (the other two serve the download script).
	insinto "${dir}/node_modules/onnxruntime-common"
	doins -r "${WORKDIR}/common"/{dist,package.json}
	dodoc "${WORKDIR}/${PN}/README.md"
}
