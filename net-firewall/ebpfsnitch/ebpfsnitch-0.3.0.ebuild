# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )

inherit cmake linux-info python-single-r1 systemd

VMLINUX_COMMIT="c32912840154a82205530cd6d498b346ac73a6d1"
VMLINUX_PV="6.19"

DESCRIPTION="Application-level firewall for Linux based on eBPF and NFQUEUE"
HOMEPAGE="https://github.com/harporoeder/ebpfsnitch"
SRC_URI="https://github.com/harporoeder/${PN}/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz
	https://raw.githubusercontent.com/libbpf/vmlinux.h/${VMLINUX_COMMIT}/include/x86_64/vmlinux_${VMLINUX_PV}.h
	-> ${PN}-vmlinux-${VMLINUX_PV}.h"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"
IUSE="gui"
REQUIRED_USE="gui? ( ${PYTHON_REQUIRED_USE} )"

DEPEND="dev-libs/boost:=
	dev-libs/libbpf:=
	dev-libs/libfmt:=
	dev-libs/spdlog:=
	net-libs/libmnl
	net-libs/libnetfilter_queue
	net-libs/libnfnetlink"
# shellcheck disable=SC2016
RDEPEND="${DEPEND}
	acct-group/ebpfsnitch
	net-firewall/conntrack-tools
	net-firewall/iptables
	gui? (
		${PYTHON_DEPS}
		$(python_gen_cond_dep 'dev-python/pyqt6[gui,widgets,${PYTHON_USEDEP}]')
	)"
BDEPEND="dev-util/xxd
	llvm-core/clang[llvm_targets_BPF]
	virtual/pkgconfig"

PATCHES=(
	"${FILESDIR}/${PN}-cmake.patch"
	"${FILESDIR}/${PN}-libbpf-1.patch"
	"${FILESDIR}/${PN}-missing-include.patch"
	"${FILESDIR}/${PN}-pyqt6.patch"
	"${FILESDIR}/${PN}-select-restrict.patch"
	"${FILESDIR}/${PN}-socket-mode.patch"
)

CONFIG_CHECK="~BPF_EVENTS ~BPF_SYSCALL ~DEBUG_INFO_BTF ~IP6_NF_MANGLE ~IP_NF_MANGLE ~KPROBES
	~NETFILTER_NETLINK_QUEUE ~NETFILTER_XT_MATCH_CONNTRACK ~NETFILTER_XT_TARGET_NFQUEUE"
ERROR_DEBUG_INFO_BTF="CONFIG_DEBUG_INFO_BTF is required: the probes use CO-RE relocations,
which libbpf resolves against /sys/kernel/btf/vmlinux."

pkg_setup() {
	linux-info_pkg_setup
	use gui && python-single-r1_pkg_setup
}

src_unpack() {
	unpack "${P}.tar.gz"
}

src_configure() {
	local mycmakeargs=(
		-DEBPFSNITCH_BPF_ARCH=x86
		-DEBPFSNITCH_VMLINUX_H="${DISTDIR}/${PN}-vmlinux-${VMLINUX_PV}.h"
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	newinitd "${FILESDIR}/${PN}.initd" "${PN}d"
	systemd_newunit "${FILESDIR}/${PN}d.service" "${PN}d.service"
	einstalldocs
	if use gui; then
		python_domodule ui/ebpfsnitch
		python_doscript ui/bin/ebpfsnitch
	fi
}

pkg_postinst() {
	elog "Users must be in the ebpfsnitch group to answer connection prompts:"
	elog "  usermod -aG ebpfsnitch <user>"
	elog "Rules are stored in ${EROOT}/etc/ebpfsnitchd.json."
}
