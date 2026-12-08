# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LLVM_COMPAT=( {18..23} )

inherit cmake fcaps flag-o-matic llvm-r2

DARLING_SHA="3a99039d5d7399370887b401fe959493c99a9084"
# The WebKit submodule is only built with COMPONENT_webkit. SoftLinking needs one header from it.
DARLING_WEBKIT_SHA="7fb2a4b4c3f6fab752cf0c42384d7894e7edc3da"
# Submodules used by the stock component set: "<path> <darlinghq repository> <commit>".
# cctools-port and bootstrap_cmds come from sys-devel/darling-cctools and dev-util/darling-mig.
DARLING_SUBMODULES=(
	"src/external/AvailabilityVersions darling-AvailabilityVersions e28c029a8fa46fa933cbf6d6d9a1c00978c5fad1"
	"src/external/BerkeleyDB darling-BerkeleyDB 1411173f0eb71f96ab6134de4e052d16acb8c673"
	"src/external/Console darling-Console cfcdeada6ad2eee12c08418691125443925dd25e"
	"src/external/DSTools darling-DSTools e015256b16965ac032412f2277c608c7213c03b3"
	"src/external/DirectoryService darling-DirectoryService feb9742f574ab812a210634fd3997f19b645095f"
	"src/external/Heimdal darling-Heimdal 533e37d4996f8593d8470cae94e30e7efeff87ca"
	"src/external/IOKitTools darling-IOKitTools df58be2f134f7adbdd3c760a165ad3501ee82fb5"
	"src/external/IOKitUser darling-iokituser 2198ea74427414ea343a87c6119d9fa66efaff98"
	"src/external/IOKitUser/darling/submodules/IOGraphics darling-IOGraphics 905186151d713259296f3ae9458195a7097ea323"
	"src/external/IOKitUser/darling/submodules/IOHIDFamily darling-IOHIDFamily 84ee544e3321d8f5714c76b97ca0799cdaa46d54"
	"src/external/IONetworkingFamily darling-IONetworkingFamily 28afb431947b8e8dbbb120db7632ba6de229bf23"
	"src/external/IOStorageFamily darling-iostoragefamily 33178aef923d9c99f1819db2ada253054f4dd812"
	"src/external/Libinfo darling-Libinfo f24cfd7d136571d3e6e8c7f4ed8bcfe323a35092"
	"src/external/MITKerberosShim darling-MITKerberosShim 39c014d0c54f9ae922be0d697aa6cc1b19c117b6"
	"src/external/OpenCombine OpenCombine 1c6f02c7ed8140c0ba7a783aaddb6e0685a0037b"
	"src/external/OpenDirectory darling-opendirectory b17bea0437c6398b1da9e70b02b43258122eaac5"
	"src/external/OpenLDAP darling-openldap 3b15390bbcad8234aabb3246b0552105b17118d0"
	"src/external/SecurityTokend darling-SecurityTokend c826860db4061667af6f0c3aa55282aab0924e1a"
	"src/external/SmartCardServices darling-SmartCardServices ec53ce56972565047a716ab166176f203f520393"
	"src/external/TextEdit darling-TextEdit 22a7d06fa0edd0dd9f17210338ab0ff6f0f155f6"
	"src/external/adv_cmds darling-adv_cmds 56dcf5ebeb822650d7929f666be58544b2391f6e"
	"src/external/apr darling-apr 5aa6eba89e497a67f1b9db7842371141a8616674"
	"src/external/architecture darling-architecture 48a4f981fa5e46116c2c481d068cf7de4ad192ce"
	"src/external/awk darling-awk 5d46e527461bce5fa10b89320a1c6ce5f1ae38b6"
	"src/external/bash darling-bash 24947de540107da49a8e764c30ea53df361f0734"
	"src/external/basic_cmds darling-basic_cmds b1ed4f0f6a981590542071d8b36535cf3e441be0"
	"src/external/bc darling-bc 666e93c8223f509ae9c3c69e3c20af45d49a749c"
	"src/external/bind9 darling-bind9 7542d50b3087edb4a46a2bdb11ba75034aa2bffa"
	"src/external/bomutils bomutils c2796cb074aa81e122b16a42164b62945de9a293"
	"src/external/brotli brotli 717514a67b3f8abf53365d4471a102a60fff8ef5"
	"src/external/bsm darling-bsm bec0dd61bb07469d1fcb3985822d350abc9934f7"
	"src/external/bzip2 darling-bzip2 f5d283e9316e3f6aaa88b07afb81d63a8503b130"
	"src/external/cctools darling-cctools 4939165c9e0b7ead460aebe4e9210f653103e60d"
	"src/external/cfnetwork darling-cfnetwork 0f036e36edee4392caa5a67935d8e5c073e18661"
	"src/external/cocotron darling-cocotron 2a7b410432948adb54e534a9e5256a5328c4b26b"
	"src/external/commoncrypto darling-commoncrypto 48d18ddb12f52019858013707e1df46400c89b9e"
	"src/external/compiler-rt darling-compiler-rt b9cde1220085b4c669d1aff700f2db4ada979008"
	"src/external/configd darling-configd 5231009b2fe2d9ee2ef899976751e099e8606ec9"
	"src/external/copyfile darling-copyfile b5679e39e90f85719ecc32aa3d7db81c6aed1a80"
	"src/external/corecrypto darling-corecrypto d5d523c28ae557db134d9ab937b642aa118b2c38"
	"src/external/corefoundation darling-corefoundation 0958a4a0693830d115fb5d119826dd9412fcc779"
	"src/external/corefoundation/submodules/swift-corelibs-foundation darling-swift-corelibs-foundation bec43f6507ca3f8373b51e97b1cfb80b58ce8845"
	"src/external/coretls darling-coretls 7f7067f4f4b90aef1362028fbb0a309ae0c92a78"
	"src/external/crontabs darling-crontabs 70623f4f192da75364ed854d8bb03ed13a4a91f5"
	"src/external/csu darling-Csu 49877386689292ae616751256b01e38735aa3b4d"
	"src/external/cups darling-cups d31f3a5701edec94b4e0bc09a249b3977b9c72ac"
	"src/external/curl darling-curl 098513685a84ac6a7c1500ef448017b265694e20"
	"src/external/darling-dmg darling-dmg 9970e1606de77ec1074076f8a237a24c624d4045"
	"src/external/darlingserver darlingserver aca01f82cbabec9d07747ca5c027a94bf68bed7c"
	"src/external/dbuskit darling-dbuskit c1333df9dcfee1fcbe2a4ada598d6109847d9418"
	"src/external/doc_cmds darling-doc_cmds 60c6a2b858abe1f27b441f479aad2b0a9d0f9ba2"
	"src/external/dtrace darling-dtrace fd2a404c772e8ce1d29f210032e9831fa845f688"
	"src/external/dyld darling-dyld 5e30a5f48a7423220ac54dcdaeed912ac1019fb9"
	"src/external/energytrace darling-energytrace e277fcfd430ddab2d8b52187cf480f2857629104"
	"src/external/expat darling-expat 4cf032f8a0158111f5cc3e8f9a4bcef55b58cf68"
	"src/external/file darling-file c6ee65265d253d24b1a496f8ca54b5e449fe108c"
	"src/external/file_cmds darling-file_cmds faa0d0e8b55a34a5d0ef262e68470ac4053995c3"
	"src/external/files darling-files 1c45a50ae0d6ca5bbb8b01d2b588f52bc0e39263"
	"src/external/fmdb fmdb 06ccf5a9a93ab6f44eec4e07ca6008f2864ada9e"
	"src/external/foundation darling-foundation 20c5cf97e272e5eda81e49a3ed5680d6f5dcf550"
	"src/external/gnudiff darling-gnudiff ae0ab716658296164a032be7406f082cdc31c954"
	"src/external/gpatch darling-gpatch 49acc897e8cb832a26b7ac4d2f7db51d3c6ba037"
	"src/external/grep darling-grep 36df621fb71affef3f577a97f48f3590cde70a90"
	"src/external/groff darling-groff 10dd5a6be4915a99065bc15dfc6b6b1e9e1a2714"
	"src/external/icu darling-icu 89b3618a521950763c46a3cea07c4e36e0cb3baf"
	"src/external/installer darling-installer 828be58d4cc0a36a6073009ba892cfdf75885e4d"
	"src/external/iokitd darling-iokitd 4dbb5fea6cdc165aa46c6e56fe89151e9e62ec46"
	"src/external/iterm darling-iterm 2b5dce2dd3d0e5e3b711fe1954f5e7cea3774ec7"
	"src/external/keymgr darling-keymgr 2b18215b122f6db25f3aa44ae3a9c7ff79704b5f"
	"src/external/less darling-less e7bc6ea753e554b1672c6284a754e0b32382ab45"
	"src/external/libarchive darling-libarchive 998d739c602a1b35e2377ec9161e9c13d1d8604d"
	"src/external/libauto darling-libauto 2be7312b25736a8e9fc12058d63cbb79eb5f4e25"
	"src/external/libc darling-Libc 59f9937120004ec0cb79040238145df95fb30cdf"
	"src/external/libclosure darling-libclosure b053fa27bb4abe1069cc1397da210ec2be127187"
	"src/external/libcxx darling-libcxx df392543c42c6eb9e149331d1ed4c767f685d14e"
	"src/external/libcxxabi darling-libcxxabi f4921c6fb955624bbc86bf81a65e06d23198c54b"
	"src/external/libdispatch darling-libdispatch 820e37e0e7937d8649e384bf5804f34365ae3646"
	"src/external/libedit darling-libedit f9b44b8541614e33b09451fc2847f7e30bfb9b70"
	"src/external/libffi darling-libffi 8acf2b465f9606945652047f706f4282ad058546"
	"src/external/libiconv darling-libiconv a1cbcb4d573c2c601f1f89a70c717297ceb86180"
	"src/external/libkqueue darling-libkqueue 3ac3c834c3bb5f0de0837d5b2c10ca47074e5ae2"
	"src/external/liblzma darling-liblzma 9f53b9bcc4c8abf5d5a439d0bd21c34a62fb937f"
	"src/external/libmalloc darling-libmalloc 85451d4de94a600ea42c259112292b62ffffb20d"
	"src/external/libnetwork darling-libnetwork c49b1cac7422f5721cfd7a462e73dd31a8b273ce"
	"src/external/libnotify darling-Libnotify b01dce8283413efa50a7f6f672093254a656fd5d"
	"src/external/libpcap darling-libpcap bd2c4e2e4abfee596fb88a25082db5ddda60f490"
	"src/external/libplatform darling-libplatform 9873e0c1ecc0aca165be8e8502a242376048302d"
	"src/external/libpthread darling-libpthread a02554a4a09b55cdca9f22ef7a149d86ffe94758"
	"src/external/libresolv darling-libresolv f44516c70466761ea9b7b702957f70841b83118f"
	"src/external/libressl-2.2.9 darling-libressl 3dc748158e797072f36bd89085a858b4c4f14ce5"
	"src/external/libressl-2.5.5 darling-libressl 28912278b83f3db5be396d73d19dbe7bea4ab978"
	"src/external/libressl-2.6.5 darling-libressl a5eae3223f20977a4cc58c4af568b5faf12e2430"
	"src/external/libressl-2.8.3 darling-libressl d54701dcbeb6f82ac09c9fc2b4bc920f972230c2"
	"src/external/libressl-3.3.6 darling-libressl d613d5d9ce90f99e48fecd888fc3373684dd7647"
	"src/external/librpcsvc darling-librpcsvc 0cc1d42e53c61446616719597e96b29aeda51eb3"
	"src/external/libstdcxx darling-libstdcxx 7addceb422ffed72bc82afd115787e50f284a71e"
	"src/external/libsystem darling-Libsystem 0bf142bdb575d9e1d921b6bfc159b753c46b7d6b"
	"src/external/libtelnet darling-libtelnet 1ebd4eef48d06e6411ed2a0f60ba5d3fce5ab455"
	"src/external/libtrace darling-libtrace 733930ed0a9374c9feb344cfec4e81317b25d2e6"
	"src/external/libunwind darling-libunwind dc0d2ed79370de632b6ef56e3719dc2b355dadf8"
	"src/external/libutil darling-libutil 423b1cc3da30228714511ba1deca8d228401a697"
	"src/external/libxml2 darling-libxml2 cc995e5c8bb1aba034609fb7a374d865d2247d00"
	"src/external/libxpc darling-libxpc 135b06c125f61f95437e75b03bdb254692dc9b77"
	"src/external/libxslt darling-libxslt 50d22bd5b761a1885009b690e48d858ff73e768b"
	"src/external/lsof darling-lsof 624f12f29eda02b05c4038ee87c10a1cd3800f27"
	"src/external/lzfse lzfse 451f291743bb919cb1b78ced4110402fca52cf97"
	"src/external/mDNSResponder darling-mDNSResponder 53da3f3fc51f7ba9b791359c1d6218997c8a959c"
	"src/external/mail_cmds darling-mail_cmds b6efc8a78f31392bb0d152f1301fe6d0414bad21"
	"src/external/man darling-man 9af6690f3c7c3c713bb0a20ba1163d3c4278257d"
	"src/external/metal darling-metal 0041872abe14bc960f28b9c4c045c2a097b08188"
	"src/external/metal/deps/indium indium 0b82f1118444fd8327ba4bb61106153dca0aa403"
	"src/external/metal/deps/mslc mslc 878fb060f0f0b68e05c1bad7697ed31e6e5e76ee"
	"src/external/misc_cmds darling-misc_cmds 85b24ec0e2625d75e7ee75b597b9134a49d18b1f"
	"src/external/nano darling-nano 7514f5f1115fffedd8fc2095107ca86ff82c54d6"
	"src/external/ncurses darling-ncurses 8aab5f656c0f7a655180a4a4090d560d4e4f1b5d"
	"src/external/netcat darling-netcat fd29177d56d84f88406e33784c327ebabfe7be58"
	"src/external/network_cmds darling-network_cmds 9a0a90e2021ecdde91986b91f65a236eda158023"
	"src/external/nghttp2 darling-nghttp2 1a1853837b4350d4393bd25e1e4cb6018ab2d918"
	"src/external/objc4 darling-objc4 220157bed1f974a60101f5faa19e2a1e4e748bd0"
	"src/external/openal-soft openal-soft 21fb637723111dc156680627951845576ceec7ad"
	"src/external/openjdk darling-openjdk 5a541c1844a9508e48b3addaf2d38775683abb38"
	"src/external/openpam darling-openpam 8362545bac04032fcf59287cd66e6f4662a3692b"
	"src/external/openpam/darling/submodules/pam_modules darling-pam_modules 241bbee0da845d1dfebc747b16a62aaed22f165b"
	"src/external/openssh darling-openssh 7030f223c5fe24b97f89da65cf83a10967839eed"
	"src/external/openssl darling-openssl bcd14905aaa9d65ff8676e272390fabd9535f089"
	"src/external/openssl_certificates darling-openssl_certificates 134cc530f87754ef98b009ed2a2215689ab4a390"
	"src/external/passwordserver_sasl darling-passwordserver_sasl 45019fa25adf5ad5713d9e39df3b72e420dccc96"
	"src/external/patch_cmds darling-patch_cmds 0670c7fbadfd715ac78d5476552788416cad0020"
	"src/external/pcre darling-pcre 6f67e33869a2b08da9465034c41e64e16fc7faf9"
	"src/external/perl darling-perl 5ddb51e52b76993de2aa2d36732fc66f03c5d4b9"
	"src/external/pyobjc darling-pyobjc d1a7440efe1c1090b256273ae91831186f7afde4"
	"src/external/python darling-python 24800cec23749653800350b765f5c90d0acf9601"
	"src/external/python_modules darling-python_modules ec17f9d181a31165e7bf3054af2663b7ab6436a4"
	"src/external/remote_cmds darling-remote_cmds 3bb9f88724726d0d3073c04dfdc4785564113341"
	"src/external/removefile darling-removefile 3cd493871f27130f9cf64c31daab9cca2ee17726"
	"src/external/rsync darling-rsync 316c5b6b2780a28179f692f3fc0d63ebc2985705"
	"src/external/ruby darling-ruby 95af737d07d76446432bb15cbf3ec43c7ff7289f"
	"src/external/screen darling-screen 4bed52587563ede850bf9ff834567478ac1e616b"
	"src/external/security darling-security d2c38867f01df16073f63516ed32c4b65a69082e"
	"src/external/shell_cmds darling-shell_cmds 0898ceef526c0275cba3a893c21547f5979af88d"
	"src/external/sqlite darling-sqlite 9655e9b59f337e583c681695248131ef8c746b34"
	"src/external/stanford-srp stanford-srp 953671e1600801bf4133f64f185080e7a60ac00e"
	"src/external/swift darling-swift e14e44f8a5166d0bf1fff71f24ed03eb7d6fc262"
	"src/external/swift-cmark swift-cmark 924936d0427cb25a61169739a7660230bffa6ea6"
	"src/external/swift-foundation swift-foundation d72ae913dc24638420d319df8d6805b8b7f55592"
	"src/external/syslog darling-syslog c123c596b1e95b11da187fac5edf75ea840034dc"
	"src/external/system_cmds darling-system_cmds e22d641c2b96a14d5e3f880ddaa18ac2d43ccaec"
	"src/external/tcsh darling-tcsh 7737644ec31303be19c533aab093209f3458e060"
	"src/external/text_cmds darling-text_cmds 3edd740c82b8b87c17ec9cfaae7606f6176626df"
	"src/external/top darling-top 4e27f81b5cfeef9d31d8fe5d938a80d26cca9ab5"
	"src/external/usertemplate darling-usertemplate 5f8cca97aa03ff9290d6ccc0a4d185aa1a913875"
	"src/external/vim darling-vim 7f8da1dd66fc8f0654ebfa597b6013c8cf15185a"
	"src/external/xar darling-xar 887bd4f42eb4ac9139a7f621b5811065aa86f3e3"
	"src/external/xnu darling-xnu a3aa243fc3f54cd13f4af8d7442a2cf240867e68"
	"src/external/zip darling-zip 47879d4d856dcce0d486a7ad811e16a31574f342"
	"src/external/zlib darling-zlib 373422f5ad69d5be8b3f3d976e5b087e49d9ac53"
	"src/external/zsh darling-zsh e1a4d4f4d228e97e6e92e1e87832a39339717ef8"
)
DESCRIPTION="Translation layer for running macOS software on Linux"
HOMEPAGE="https://www.darlinghq.org/ https://github.com/darlinghq/darling"
SRC_URI="https://github.com/darlinghq/darling/archive/${DARLING_SHA}.tar.gz -> darling-${DARLING_SHA}.tar.gz"
for _sm in "${DARLING_SUBMODULES[@]}"; do
	# shellcheck disable=SC2206
	_f=( ${_sm} )
	SRC_URI+=" https://github.com/darlinghq/${_f[1]}/archive/${_f[2]}.tar.gz -> ${_f[1]}-${_f[2]}.tar.gz"
done
unset _f _sm
# GitHub archives carry Git LFS pointers, and darling's LFS server only serves objects to
# clients that send the LFS Accept header.
SRC_URI+=" https://github.com/Tatsh/tatsh-overlay/releases/download/__distfiles__/darling-icu-icudt78l-791d8f47.dat.xz"
SRC_URI+=" https://raw.githubusercontent.com/darlinghq/darling-webkit/${DARLING_WEBKIT_SHA}/Source/WTF/wtf/darwin/WeakLinking.h -> darling-webkit-WeakLinking-${DARLING_WEBKIT_SHA}.h"
S="${WORKDIR}/darling-${DARLING_SHA}"

LICENSE="GPL-3 Apache-2.0 APSL-2 BSD BSD-2 ISC LGPL-2.1+ MIT ZLIB"
SLOT="0"
KEYWORDS="~amd64"
IUSE="metal"

# shellcheck disable=SC2016
DEPEND="
	media-libs/alsa-lib
	media-libs/fontconfig
	media-libs/freetype
	media-libs/giflib
	media-libs/libglvnd
	media-libs/libjpeg-turbo
	media-libs/libpng
	media-libs/libpulse
	media-libs/tiff
	media-video/ffmpeg:=
	sys-apps/dbus
	sys-fs/fuse:0
	virtual/glu
	x11-libs/cairo
	x11-libs/libX11
	x11-libs/libXcursor
	x11-libs/libXext
	x11-libs/libXrandr
	x11-libs/libxkbfile
	metal? (
		media-libs/vulkan-loader
		$(llvm_gen_dep 'llvm-core/llvm:${LLVM_SLOT}')
	)
"
RDEPEND="${DEPEND}"
# shellcheck disable=SC2016
BDEPEND="
	app-alternatives/lex
	app-alternatives/yacc
	app-arch/xz-utils
	dev-util/darling-mig
	sys-devel/darling-cctools
	sys-libs/libcap
	virtual/pkgconfig
	$(llvm_gen_dep 'llvm-core/clang:${LLVM_SLOT}')
"

PATCHES=(
	"${FILESDIR}/${PN}-0003-Add-USE_SYSTEM_CCTOOLS-and-USE_SYSTEM_MIG-options.patch"
	"${FILESDIR}/${PN}-0012-Restore-the-working-directory-after-joining-the-mo.patch"
	"${FILESDIR}/${PN}-0013-Link-host-directories-into-the-prefix-at-the-same-.patch"
)

FILECAPS=( cap_sys_admin+ep usr/libexec/darling/usr/sbin/fseventsd )

src_unpack() {
	unpack "darling-${DARLING_SHA}.tar.gz"
	local f sm
	for sm in "${DARLING_SUBMODULES[@]}"; do
		# shellcheck disable=SC2206
		f=( ${sm} )
		mkdir -p "${S}/${f[0]}" || die
		tar -xzf "${DISTDIR}/${f[1]}-${f[2]}.tar.gz" -C "${S}/${f[0]}" --strip-components=1 || die
	done
	cp "${DISTDIR}/darling-icu-icudt78l-791d8f47.dat.xz" \
		"${S}/src/external/icu/darling/data/icudt78l.dat.xz" || die
	cp --remove-destination "${DISTDIR}/darling-webkit-WeakLinking-${DARLING_WEBKIT_SHA}.h" \
		"${S}/src/softlinking/include/SoftLinking/WeakLinking.h" || die
}

src_prepare() {
	# JavaScriptCore is only built with COMPONENT_jsc and is not fetched. Its SDK header link would
	# dangle and fail the configure-time SDK check.
	rm "${S}/framework-include/JavaScriptCore" || die
	# The real WebKit is only built with COMPONENT_webkit and is not fetched. Without it the stub
	# framework is built instead, so point the SDK headers back at the stub's headers.
	ln -sfn ../../../../../../../../../../../../src/frameworks/WebKit/include/WebKit \
		"${S}/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Versions/A/Headers" ||
		die
	# The host-side ad-hoc signing checker needs cctools-port's Mach-O headers, and cctools-port
	# is not fetched (USE_SYSTEM_CCTOOLS). It is a test program and is not installed.
	# shellcheck disable=SC2016
	sed -e '/add_subdirectory(${CMAKE_SOURCE_DIR}\/tests\/adhoc-sign /d' -i src/CMakeLists.txt || die
	cmake_src_prepare
}

src_configure() {
	llvm_prepend_path "${LLVM_SLOT}"
	local -x CC="${CHOST}-clang" CXX="${CHOST}-clang++"
	# Most of Darling is built for the Darwin target and linked by ld64, which supports neither GNU ld
	# options nor LTO.
	filter-lto
	local -x LDFLAGS=""
	local mycmakeargs=(
		-DCOMPILE_PY2_BYTECODE=OFF
		-DDARLING_NO_CCACHE=ON
		-DENABLE_METAL="$(usex metal ON OFF)"
		-DUSE_SYSTEM_CCTOOLS=ON
		-DUSE_SYSTEM_MIG=ON
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	# Darling needs its empty directories (e.g. proc is where procfs gets mounted); Portage drops them
	local dir
	while IFS= read -r -d '' dir; do
		keepdir "${dir#"${ED}"}"
	done < <(find "${ED}/usr/libexec/darling" -type d -empty -print0 || die)
}

pkg_postinst() {
	fcaps_pkg_postinst
	if [[ -n ${REPLACING_VERSIONS} ]]; then
		elog "A running Darling container continues to use the files from before this update. Each user"
		elog "with a running container must stop it with:"
		elog "  darling shutdown"
		elog "To stop every Darling container on the system, run as root:"
		elog "  pkill -x darlingserver"
	fi
}
