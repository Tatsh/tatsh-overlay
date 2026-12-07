# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DOTNET_PKG_COMPAT=10.0
NUGETS="
	asmresolver.dotnet@6.0.1
	asmresolver.pe.file@6.0.1
	asmresolver.pe@6.0.1
	asmresolver@6.0.1
	assetripper.checksum@1.1.0
	assetripper.cil@1.3.1
	assetripper.cil@1.3.2
	assetripper.conversions.crunch@1.0.3
	assetripper.conversions.fastpng@1.1.0
	assetripper.conversions.unitycrunch@1.0.3
	assetripper.cpp2il.core@1.0.9
	assetripper.gee.external.capstone@2.3.2
	assetripper.gui.web.dependencies@1.1.0
	assetripper.hashalgorithms@1.0.0
	assetripper.icsharpcode.decompiler@11.0.0.9495
	assetripper.io.endian@2.1.0
	assetripper.libcpp2il@1.0.9
	assetripper.mining.predefinedassets@1.5.0
	assetripper.nativedialogs@1.1.2
	assetripper.primitives@3.1.6
	assetripper.primitives@3.2.0
	assetripper.sharpgltf.core@1.0.2
	assetripper.sharpgltf.runtime@1.0.2
	assetripper.sharpgltf.toolkit@1.0.2
	assetripper.sourcegenerated@1.4.0
	assetripper.text.html@2.1.0
	assetripper.text.sourcegeneration@1.2.3
	assetripper.texturedecoder@2.6.3
	assetripper.tpk@2.0.0
	basic.reference.assemblies.net100@1.8.11
	disarm@2022.1.0-master.99
	fmod5sharp@3.1.0
	iced@1.21.0
	indexrange@1.1.0
	isexternalinit@1.0.3
	k4os.compression.lz4@1.3.8
	microsoft.aspnetcore.openapi@10.0.11
	microsoft.bcl.asyncinterfaces@10.0.11
	microsoft.bcl.memory@10.0.11
	microsoft.bcl.memory@9.0.0
	microsoft.codeanalysis.analyzers@3.3.4
	microsoft.codeanalysis.analyzers@5.3.0
	microsoft.codeanalysis.common@4.11.0
	microsoft.codeanalysis.common@5.0.0
	microsoft.codeanalysis.csharp@5.0.0
	microsoft.extensions.apidescription.server@10.0.0
	microsoft.netcore.platforms@1.1.0
	microsoft.openapi@2.10.0
	microsoft.openapi@2.7.5
	naudio.core@2.0.0
	naudio.core@2.2.1
	naudio.core@3.0.1
	naudio.vorbis@1.5.0
	netstandard.library@2.0.3
	nvorbis@0.10.4
	oggvorbisencoder@1.2.2
	ookii.commandline@5.0.0
	ookii.common@1.0.0
	oqo0.swaggerthemes@1.4.3
	polysharp@1.16.0
	sharpcompress@0.49.1
	sharpcompress@0.50.4
	sourcegenerator.foundations@2.0.16
	stbimagewritesharp@1.16.7
	swashbuckle.aspnetcore.swagger@10.2.3
	swashbuckle.aspnetcore.swaggergen@10.2.3
	swashbuckle.aspnetcore.swaggerui@10.2.3
	swashbuckle.aspnetcore@10.2.3
	system.buffers@4.6.0
	system.buffers@4.6.1
	system.collections.immutable@9.0.0
	system.io.hashing@9.0.7
	system.io.pipelines@10.0.11
	system.memory@4.5.5
	system.memory@4.6.0
	system.memory@4.6.3
	system.numerics.tensors@10.0.0-preview.5.25277.114
	system.numerics.tensors@10.0.0-rc.1.25451.107
	system.numerics.tensors@9.0.0
	system.numerics.vectors@4.6.0
	system.numerics.vectors@4.6.1
	system.reflection.metadata@9.0.0
	system.runtime.compilerservices.unsafe@6.0.0
	system.runtime.compilerservices.unsafe@6.1.0
	system.runtime.compilerservices.unsafe@6.1.2
	system.text.encoding.codepages@8.0.0
	system.text.encodings.web@10.0.11
	system.text.json@10.0.11
	system.threading.tasks.extensions@4.6.0
	system.threading.tasks.extensions@4.6.3
	terrafx.interop.windows@10.0.26100.6
	zstdsharp.port@0.8.8
"

inherit dotnet-pkg

DESCRIPTION="Extract and export assets from Unity serialized files and bundles"
HOMEPAGE="https://assetripper.github.io/AssetRipper/ https://github.com/AssetRipper/AssetRipper"
SRC_URI="
	https://github.com/AssetRipper/AssetRipper/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
	${NUGET_URIS}
"
S="${WORKDIR}/AssetRipper-${PV}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

DOTNET_PKG_PROJECTS=( "${S}/Source/AssetRipper.GUI.Free/AssetRipper.GUI.Free.csproj" )
# A framework-dependent build instead of upstream's NativeAOT one, which needs
# the ILCompiler packages.
DOTNET_PKG_RESTORE_EXTRA_ARGS=( -p:PublishAot=false )
DOTNET_PKG_BUILD_EXTRA_ARGS=( -p:PublishAot=false )

# The source generators reference Roslyn 5.6, which the compiler of the .NET 10
# SDK feature bands before 10.0.4xx refuses to load (CS9057), silently
# dropping the generated code. They build and run fine against Roslyn 5.0.
PATCHES=( "${FILESDIR}/${PN}-roslyn-5.0.patch" )

src_install() {
	dotnet-pkg_src_install
	dotnet-pkg-base_dolauncher "/usr/share/${P}/AssetRipper.GUI.Free" "${PN}"
	dodoc README.md
}
