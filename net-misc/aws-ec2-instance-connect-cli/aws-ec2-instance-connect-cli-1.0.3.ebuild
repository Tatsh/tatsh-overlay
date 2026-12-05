# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYPI_PN="ec2instanceconnectcli"
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="SSH and SFTP to EC2 instances with EC2 Instance Connect (mssh, msftp)"
HOMEPAGE="https://github.com/aws/aws-ec2-instance-connect-cli https://pypi.org/project/ec2instanceconnectcli/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=">=dev-python/botocore-1.12.179[${PYTHON_USEDEP}]
	>=dev-python/cryptography-39.0.1[${PYTHON_USEDEP}]
	virtual/openssh"

python_install_all() {
	distutils-r1_python_install_all
	# Windows launchers.
	rm "${ED}"/usr/bin/*.cmd || die
}
