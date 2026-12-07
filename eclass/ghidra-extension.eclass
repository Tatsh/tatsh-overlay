# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# @ECLASS: ghidra-extension.eclass
# @MAINTAINER:
# Andrew Udvare <audvare@gmail.com>
# @AUTHOR:
# Andrew Udvare <audvare@gmail.com>
# @SUPPORTED_EAPIS: 8
# @BLURB: install Ghidra extensions
# @DESCRIPTION:
# Installs a Ghidra extension into the installation-wide extension directory,
# /opt/ghidra/Ghidra/Extensions/, where Ghidra picks it up for every user of the
# installation. See "Ghidra Extension Notes" in /opt/ghidra/GettingStarted.md.
#
# The layout is ::guru's dev-util/ghidra, which installs the upstream
# distribution under /opt/ghidra and uses SLOT="0/${PV}", so the := dependency
# below rebuilds extensions on every Ghidra upgrade.
#
# Upstreams publish one prebuilt archive per Ghidra release and present them as
# if each only worked with the exact Ghidra version it was built against. That
# is not what Ghidra actually enforces. The whole check is a string comparison
# of the version= property in extension.properties against
# Application.getApplicationVersion(), in ExtensionTableModel.matchesGhidraVersion()
# and ExtensionInstaller (which offers an "Install Anyway" button anyway).
# ExtensionUtils.initializeExtensions(), the startup path that loads extensions
# out of Ghidra/Extensions/, performs no version check at all.
#
# The property is also not consistently a Ghidra version: some upstreams write
# their own plugin version into it instead. So this eclass rewrites version= to
# whatever dev-util/ghidra is actually installed, which is all Ghidra's own UI
# wants to see, and gates on the constraint that genuinely matters instead:
# whether the extension's bytecode still links against that Ghidra's jars. That
# is checked with jdeps, so a real incompatibility fails the build rather than
# being papered over.
#
# The remaining risk is what jdeps cannot see. It resolves class references out
# of the constant pool, so it catches removed or renamed classes but not removed
# methods, changed behaviour or reflective lookups, and Ghidra discovers plugins
# reflectively. Ghidra patch releases have been safe in practice (upstream
# builds of the same tag against 12.1.2 and 12.1.3 are byte-identical
# bytecode). ::guru's dev-util/ghidra uses its version as a subslot, so the :=
# dependency rebuilds every extension when Ghidra is upgraded, and that rebuild
# runs the jdeps check. There is no default upper bound: one would block every
# Ghidra upgrade until each extension ebuild raised it. Set GHIDRA_PV_MAX only
# for an extension known not to work with a newer Ghidra.
#
# An ebuild that fetches upstream's sources instead of one of those archives
# gets the whole build for free: if the unpacked tree has a src/main/java
# directory, this eclass compiles it against the installed Ghidra, builds and
# indexes the module's help, and assembles lib/${GHIDRA_EXT_NAME}.jar the way
# Ghidra's own Gradle plugin does. Gradle cannot be used from an ebuild because
# it resolves Ghidra's jars, its own distribution and any declared dependency
# over the network. Prefer this: the extension is then compiled against exactly
# the Ghidra it will run under, which is the mismatch everything above works
# around. Upstreams that pull dependencies from Maven and do not vendor them
# still need their prebuilt archive.
#
# Kotlin sources under src/main/java are compiled too, with kotlinc, before
# javac runs on whatever Java is left; kotlinc is handed the whole directory so
# it can resolve Kotlin references into those Java sources. An ebuild whose
# module has any .kt files must BDEPEND on dev-lang/kotlin-bin. Ghidra loads an
# extension's lib/*.jar and nothing else, so kotlin-stdlib.jar is copied in
# beside the module's own jar rather than depended on at runtime.
#
# Ghidra compiles any data/languages/*.slaspec on first use and writes the
# resulting .sla back into the extension's own directory. That works for a
# per-user install but fails once the extension is root-owned under /usr, so
# this eclass precompiles them using Ghidra's own sleigh compiler, exactly as
# Ghidra does for its bundled processor modules at build time.

case ${EAPI} in
	8) ;;
	*) die "${ECLASS}: EAPI ${EAPI:-0} unsupported." ;;
esac

# @ECLASS_VARIABLE: GHIDRA_PV
# @DEFAULT_UNSET
# @PRE_INHERIT
# @DESCRIPTION:
# Exact version of dev-util/ghidra that the distributed archive was built
# against. Documentation only as far as this eclass is concerned; ebuilds that
# fetch a prebuilt archive interpolate it into SRC_URI, which is why it must be
# set before inheriting. Ebuilds that build from source have no such version
# and leave it unset. It does not constrain the dependency: see GHIDRA_PV_MIN
# and GHIDRA_PV_MAX.

# @ECLASS_VARIABLE: GHIDRA_PV_MIN
# @PRE_INHERIT
# @DESCRIPTION:
# Oldest dev-util/ghidra the extension is known to work with, inclusive.
# Defaults to the 12.2 series.

# @ECLASS_VARIABLE: GHIDRA_PV_MAX
# @PRE_INHERIT
# @DEFAULT_UNSET
# @DESCRIPTION:
# First dev-util/ghidra the extension is known not to work with, exclusive.
# Unset by default, so upgrading Ghidra only rebuilds extensions.

# @ECLASS_VARIABLE: GHIDRA_EXT_NAME
# @REQUIRED
# @DESCRIPTION:
# Name of the installed extension directory. Ghidra identifies a module by its
# directory name, so this must be upstream's own name, which never matches the
# -bin package names used here.

# @ECLASS_VARIABLE: GHIDRA_EXT_SCRIPTS
# @DEFAULT_UNSET
# @DESCRIPTION:
# Script files in a repository that is nothing but scripts, relative to ${S}.
# Ghidra only looks for scripts inside a module, so when this is set
# src_prepare moves them under ghidra_scripts and writes the Module.manifest
# and extension.properties that make the directory one. Leave unset for
# upstreams that are already laid out as a module.

if [[ ! ${_GHIDRA_EXTENSION_ECLASS} ]]; then

inherit edo java-pkg-2 java-utils-2

EXPORT_FUNCTIONS src_prepare src_compile src_test src_install

# @ECLASS_VARIABLE: GHIDRA_HOME
# @DESCRIPTION:
# Directory dev-util/ghidra installs into.
GHIDRA_HOME="/opt/ghidra"

# @ECLASS_VARIABLE: KOTLIN_HOME
# @DESCRIPTION:
# Directory dev-lang/kotlin-bin installs into. Only used when the module has
# Kotlin sources.
KOTLIN_HOME="/usr/share/kotlin-bin"

# @ECLASS_VARIABLE: JAVA_PKG_NV_DEPEND
# @INTERNAL
# @DESCRIPTION:
# Set to the JDK in BDEPEND, so that java-utils-2 selects the VM from it rather
# than from DEPEND, which lists only Ghidra.

# @ECLASS_VARIABLE: JAVA_PKG_WANT_SOURCE
# @INTERNAL
# @DESCRIPTION:
# Set to the Java release Ghidra 12 is built for. The build and test phases
# override it with the value Ghidra's application.properties records.

# @ECLASS_VARIABLE: JAVA_PKG_WANT_TARGET
# @INTERNAL
# @DESCRIPTION:
# Set together with JAVA_PKG_WANT_SOURCE.

# @FUNCTION: _ghidra-extension_set_globals
# @INTERNAL
# @DESCRIPTION:
# Sets the global output variables provided by this eclass. Must be called once
# in global scope.
_ghidra-extension_set_globals() {
	: "${GHIDRA_PV_MIN:=12.2}"

	SLOT="0"
	RDEPEND=">=dev-util/ghidra-${GHIDRA_PV_MIN}:0="
	[[ ${GHIDRA_PV_MAX} ]] && RDEPEND+=" <dev-util/ghidra-${GHIDRA_PV_MAX}"
	# Ghidra's sleigh compiler and its jars are used at build time, so it is
	# needed in DEPEND as well as RDEPEND.
	DEPEND="${RDEPEND}"
	# jdeps and the sleigh compiler both come from the JDK.
	BDEPEND="app-arch/unzip
		>=virtual/jdk-25:*"
	# java-utils otherwise selects from DEPEND, where only Ghidra is listed.
	JAVA_PKG_NV_DEPEND=">=virtual/jdk-25:*"
	JAVA_PKG_WANT_SOURCE=25
	JAVA_PKG_WANT_TARGET=25

	if [[ ${GHIDRA_EXT_TESTS} ]]; then
		IUSE+=" test"
		RESTRICT+=" !test? ( test )"
		if [[ ${GHIDRA_EXT_TESTS} == junit5 ]]; then
			DEPEND+=" test? ( dev-java/junit:5 )"
		else
			DEPEND+=" test? ( dev-java/junit:4 )"
		fi
	fi
}
_ghidra-extension_set_globals

# @FUNCTION: ghidra-extension_src_prepare
# @DESCRIPTION:
# Applies PATCHES, runs java-pkg-2_src_prepare, then removes build-system and
# CI files that upstreams routinely ship inside the extension archive but which
# have no runtime role.
ghidra-extension_src_prepare() {
	# In EAPI 8 java-utils-2_src_prepare runs eapply_user and nothing else, so
	# PATCHES would be silently ignored. Apply it here, before eapply_user, in
	# the order default_src_prepare would have.
	if [[ -n ${PATCHES[*]} ]]; then
		eapply "${PATCHES[@]}"
	fi

	java-pkg-2_src_prepare

	local cruft
	for cruft in .github gradle gradlew gradlew.bat gradle.properties \
		build.gradle build.gradle.kts settings.gradle settings.gradle.kts \
		certification.manifest lib/*-src.zip; do
		[[ -e ${cruft} ]] && { rm -r "${cruft}" || die; }
	done

	[[ ${GHIDRA_EXT_SCRIPTS[*]} ]] && _ghidra-extension_make_module

	return 0
}

# @FUNCTION: _ghidra-extension_make_module
# @INTERNAL
# @DESCRIPTION:
# Turn a bare script repository into a module: move GHIDRA_EXT_SCRIPTS under
# ghidra_scripts and write the two files Ghidra looks for. Anything upstream
# already provides is left alone.
_ghidra-extension_make_module() {
	[[ ${GHIDRA_EXT_NAME} ]] || die "${ECLASS}: GHIDRA_EXT_NAME must be set"

	mkdir -p ghidra_scripts || die

	local script
	for script in "${GHIDRA_EXT_SCRIPTS[@]}"; do
		[[ -f ${script} ]] || die "${ECLASS}: no such script: ${script}"
		mv "${script}" ghidra_scripts/ || die
	done

	[[ -e Module.manifest ]] || : > Module.manifest || die

	# version= is rewritten by _ghidra-extension_retarget to match the Ghidra
	# being built against, so what it says here does not matter.
	[[ -e extension.properties ]] || cat > extension.properties <<-EOF || die
		name=${GHIDRA_EXT_NAME}
		description=${DESCRIPTION}
		author=
		createdOn=
		version=
	EOF
}

# @FUNCTION: _ghidra-extension_classpath
# @INTERNAL
# @DESCRIPTION:
# Echoes a classpath of every jar the installed Ghidra provides, followed by
# any jar the extension itself vendors in lib/. Extensions are left out: one
# extension must not be built or checked against another, which would make the
# result depend on what happens to be installed.
_ghidra-extension_classpath() {
	local classpath
	classpath="$(find "${ESYSROOT}${GHIDRA_HOME}" -name '*.jar' \
		-not -path '*/Ghidra/Extensions/*' -printf '%p:')" || die
	[[ ${classpath} ]] || die "${ECLASS}: found no Ghidra jars"

	local jar
	for jar in lib/*.jar; do
		[[ -f ${jar} ]] && classpath+="${jar}:"
	done

	echo "${classpath}"
}

# @FUNCTION: ghidra-extension_get_classpath
# @DESCRIPTION:
# Prints the classpath extension code builds against: the installed Ghidra's
# jars followed by the ones in lib/.
ghidra-extension_get_classpath() {
	_ghidra-extension_classpath
}

# @FUNCTION: _ghidra-extension_build_module
# @INTERNAL
# @DESCRIPTION:
# Builds lib/${GHIDRA_EXT_NAME}.jar from the module's own sources, the way
# Ghidra's Gradle plugin does: compile src/main/java, add src/main/resources,
# and add the module's help, both processed into a help set and indexed for
# full-text search. Gradle itself is not usable here because it resolves
# Ghidra's jars and any declared dependencies over the network; both are
# already on disk.
_ghidra-extension_build_module() {
	local classpath
	classpath="$(_ghidra-extension_classpath)" || die

	local sources=() kt_sources=()
	readarray -d '' sources < <(find src/main/java -name '*.java' -print0)
	readarray -d '' kt_sources < <(find src/main/java -name '*.kt' -print0)
	(( ${#sources[@]} + ${#kt_sources[@]} )) ||
		die "${ECLASS}: no sources under src/main/java"

	# Compile for the Java release Ghidra compiles its own modules with, which
	# it records. Without this ejavac asks java-config for the values, and
	# java-config reports "Couldn't find a VM dep" for a package that does not
	# depend on a VM through the usual Java virtuals.
	local -x JAVA_PKG_WANT_SOURCE JAVA_PKG_WANT_TARGET
	JAVA_PKG_WANT_SOURCE="$(sed -n 's/^application\.java\.compiler=//p' \
		"${ESYSROOT}${GHIDRA_HOME}/Ghidra/application.properties")" || die
	[[ ${JAVA_PKG_WANT_SOURCE} ]] ||
		die "${ECLASS}: no application.java.compiler in Ghidra's application.properties"
	JAVA_PKG_WANT_TARGET="${JAVA_PKG_WANT_SOURCE}"

	local classes="${T}/classes"

	if (( ${#kt_sources[@]} )); then
		# kotlinc is given the whole source directory rather than the .kt
		# files: it reads the .java ones too, which it needs to resolve
		# references from Kotlin into Java that javac has not compiled yet.
		# It emits nothing for them, so javac still runs below.
		edo kotlinc -classpath "${classpath}" -d "${classes}" -nowarn \
			src/main/java

		# Everything Kotlin emits calls into kotlin.jvm.internal, so the
		# runtime library has to travel with the extension: Ghidra loads an
		# extension's lib/*.jar and nothing else.
		mkdir -p lib || die
		cp "${ESYSROOT}${KOTLIN_HOME}/lib/kotlin-stdlib.jar" lib/ || die

		# Later stages, javac in particular, resolve against what Kotlin just
		# produced.
		classpath="${classes}:${ESYSROOT}${KOTLIN_HOME}/lib/kotlin-stdlib.jar:${classpath}"
	fi

	if (( ${#sources[@]} )); then
		ejavac -d "${classes}" -encoding UTF-8 -proc:none \
			-classpath "${classpath}" "${sources[@]}"
	fi

	[[ -d src/main/resources ]] && { cp -r src/main/resources/. "${classes}" || die; }

	if [[ -d src/main/help/help ]]; then
		local -x JAVA_HOME XDG_CACHE_HOME="${T}/cache" XDG_CONFIG_HOME="${T}/config" XDG_STATE_HOME="${T}/state"
		local -x _JAVA_OPTIONS="-Djava.io.tmpdir=${T}"
		JAVA_HOME="$(java-config -O)" || die
		mkdir -p "${XDG_CACHE_HOME}" "${XDG_CONFIG_HOME}" "${XDG_STATE_HOME}" || die

		# Ghidra's own modules ship their help inside their jars. A module's
		# TOC_Source.xml may hang its entries off theirs (<tocref id="Appendix">
		# is Base's), so pass them as dependency help, as Ghidra's Gradle build
		# does, or GHelpBuilder reports the reference as missing.
		local dep_help=() jar
		while IFS= read -r -d '' jar; do
			unzip -l "${jar}" help/TOC_Source.xml &>/dev/null && dep_help+=( "${jar}" )
		done < <(find "${ESYSROOT}${GHIDRA_HOME}/Ghidra" -path '*/lib/*.jar' \
			-not -path '*/Extensions/*' -print0)

		# Generates the help set, map and table of contents.
		edo java -cp "${classpath}" help.GHelpBuilder \
			-n "${GHIDRA_EXT_NAME}" -o "${classes}/help" \
			-hp "$(IFS=:; echo "${dep_help[*]}")" src/main/help/help
		cp -r src/main/help/help/. "${classes}/help" || die

		# The full-text search index, which GHelpBuilder does not produce.
		local javahelp
		javahelp="$(find "${ESYSROOT}${GHIDRA_HOME}" -name 'javahelp-*.jar' | head -n1)" || die
		[[ ${javahelp} ]] || die "${ECLASS}: no javahelp jar in the Ghidra installation"
		edo java -cp "${javahelp}" com.sun.java.help.search.Indexer \
			-db "${classes}/help/${GHIDRA_EXT_NAME}_JavaHelpSearch" \
			-sourcepath src/main/help/help/ topics
	fi

	mkdir -p lib || die
	jar --create --file "lib/${GHIDRA_EXT_NAME}.jar" -C "${classes}" . || die

	if [[ ${GHIDRA_EXT_TESTS} ]] && use test && [[ -d src/test ]]; then
		mv src/test "${WORKDIR}/ghidra-extension-tests" || die
	fi
	# Upstream's own archives contain everything but the sources.
	rm -r src || die
}

# @FUNCTION: ghidra-extension_get_ghidra_version
# @DESCRIPTION:
# Echoes the version of the installed dev-util/ghidra.
ghidra-extension_get_ghidra_version() {
	local prop_file="${ESYSROOT}${GHIDRA_HOME}/Ghidra/application.properties"
	[[ -f ${prop_file} ]] || die "${ECLASS}: ${prop_file} not found"

	local version
	version="$(sed -n 's/^application\.version=//p' "${prop_file}")" || die
	[[ ${version} ]] || die "${ECLASS}: no application.version in ${prop_file}"

	echo "${version}"
}

# @FUNCTION: _ghidra-extension_retarget
# @INTERNAL
# @DESCRIPTION:
# Rewrites the version= property in extension.properties to the installed
# Ghidra version, so Ghidra's extension manager reports the extension as
# matching. Ghidra never consults this value when loading an extension.
#
# Also sets name=, which is what the extension manager lists the extension
# under. In a source tree it is the @extname@ placeholder that Ghidra's Gradle
# plugin substitutes; in a prebuilt archive it already holds the module name
# this sets it to, so rewriting it is a no-op there.
_ghidra-extension_retarget() {
	local version="${1}"

	[[ -f extension.properties ]] || die "${ECLASS}: no extension.properties in ${PWD}"
	[[ ${GHIDRA_EXT_NAME} ]] || die "${ECLASS}: GHIDRA_EXT_NAME must be set"

	# Java properties allow whitespace around the separator (version = 12.1).
	sed -i -e "s/^version[[:space:]]*=.*$/version=${version}/" \
		-e "s/^name[[:space:]]*=.*$/name=${GHIDRA_EXT_NAME}/" extension.properties || die
	grep -qx "version=${version}" extension.properties ||
		die "${ECLASS}: failed to set version= in extension.properties"
	grep -qx "name=${GHIDRA_EXT_NAME}" extension.properties ||
		die "${ECLASS}: failed to set name= in extension.properties"
}

# @FUNCTION: _ghidra-extension_ghidra_packages
# @INTERNAL
# @DESCRIPTION:
# Echoes every Java package that Ghidra's own modules provide, one per line.
# Ghidra builds each module into lib/<module name>.jar and installs that
# module's third-party dependencies beside it under their own names, so this is
# the set of packages that are Ghidra's API rather than a library Ghidra
# happens to bundle. Other installed extensions are skipped: an extension must
# not be allowed to link against another extension.
_ghidra-extension_ghidra_packages() {
	local dir name jars=()
	for dir in "${ESYSROOT}${GHIDRA_HOME}"/Ghidra/*/*/; do
		[[ ${dir} == */Ghidra/Extensions/* ]] && continue
		name="$(basename "${dir}")"
		[[ -f ${dir}lib/${name}.jar ]] && jars+=( "${dir}lib/${name}.jar" )
	done
	(( ${#jars[@]} )) || die "${ECLASS}: found no Ghidra module jars"

	local jar
	for jar in "${jars[@]}"; do
		# Resource-only modules ship a jar with no classes at all.
		unzip -Z1 "${jar}" '*.class' 2>/dev/null
	done | sed -n 's|/[^/]*\.class$||p' | tr / . | sort -u
}

# @FUNCTION: _ghidra-extension_check_linkage
# @INTERNAL
# @DESCRIPTION:
# Verifies with jdeps that every class the extension's own jars reference
# resolves against the installed Ghidra's jars plus the JDK. This is the real
# compatibility constraint that the version= property only pretends to express.
# A no-op for extensions that ship no jars, such as script-only ones.
_ghidra-extension_check_linkage() {
	local jars=()
	readarray -d '' jars < <(find lib -name '*.jar' -print0 2>/dev/null)
	(( ${#jars[@]} )) || return 0

	local java_release
	java_release="$(sed -n 's/^application\.java\.compiler=//p' \
		"${ESYSROOT}${GHIDRA_HOME}/Ghidra/application.properties")" || die
	[[ ${java_release} ]] || die "${ECLASS}: no Ghidra Java compiler version"

	local packages="${T}/ghidra-packages"
	_ghidra-extension_ghidra_packages > "${packages}" || die

	local ghidra_cp
	ghidra_cp="$(find "${ESYSROOT}${GHIDRA_HOME}" -name '*.jar' \
		-not -path '*/Ghidra/Extensions/*' -printf '%p:')" || die
	[[ ${ghidra_cp} ]] || die "${ECLASS}: found no Ghidra jars to link against"

	# jdeps reports findings on stdout and exits 0 either way, so the output
	# itself is the verdict.
	local jar other classpath deps missing
	for jar in "${jars[@]}"; do
		# Only code written against Ghidra can break against a different
		# Ghidra. Third-party jars vendored into an extension reference no
		# Ghidra package, and routinely reference optional dependencies they do
		# not ship, which would otherwise be reported as incompatibilities.
		deps="$(jdeps --multi-release "${java_release}" -verbose:package "${jar}" 2>/dev/null |
			awk '/^[[:space:]]/ { print $3 }' | sort -u)" || die "jdeps failed on ${jar}"
		if ! grep -qxF -f "${packages}" <<<"${deps}"; then
			einfo "Skipping ${jar}, it does not use Ghidra's API"
			continue
		fi

		# Ghidra puts every jar in a module's lib/ on the classpath, so a
		# reference from one of an extension's jars into another resolves at
		# runtime and is not an incompatibility with Ghidra. The jar under
		# analysis is left off its own classpath, otherwise jdeps reports it as
		# a split package.
		classpath="${ghidra_cp}"
		for other in "${jars[@]}"; do
			[[ ${other} == "${jar}" ]] || classpath+="${other}:"
		done

		einfo "Checking ${jar} against Ghidra ${1}"
		missing="$(jdeps --multi-release "${java_release}" --class-path "${classpath}" \
			--missing-deps "${jar}" 2>/dev/null)" || die "jdeps failed on ${jar}"
		if [[ ${missing} ]]; then
			eerror "${jar} references classes that Ghidra ${1} does not provide:"
			eerror "${missing}"
			die "${ECLASS}: ${jar} is not binary compatible with Ghidra ${1}"
		fi
	done
}

# @FUNCTION: ghidra-extension_src_compile
# @DESCRIPTION:
# Builds the extension from its sources if the ebuild fetched sources rather
# than one of upstream's prebuilt archives, which is what a src/main/java
# directory means. Then retargets the extension at the installed Ghidra,
# verifies that it actually links against it, and precompiles every
# data/languages/*.slaspec with Ghidra's sleigh compiler so that Ghidra never
# has to write into the read-only installed extension directory.
ghidra-extension_src_compile() {
	[[ -d src/main/java ]] && _ghidra-extension_build_module

	local ghidra_version
	ghidra_version="$(ghidra-extension_get_ghidra_version)" || die

	_ghidra-extension_check_linkage "${ghidra_version}"
	_ghidra-extension_retarget "${ghidra_version}"

	local langdir=data/languages
	local specs=( "${langdir}"/*.slaspec )
	[[ -f ${specs[0]} ]] || return 0

	local -x JAVA_HOME
	JAVA_HOME="$(java-config -O)" || die
	# Ghidra 12.2 writes logs and caches under these; unset, it uses the
	# passwd home directory rather than ${HOME}, which the sandbox denies.
	local -x XDG_CACHE_HOME="${T}/cache" XDG_CONFIG_HOME="${T}/config" XDG_STATE_HOME="${T}/state"
	local -x _JAVA_OPTIONS="-Djava.io.tmpdir=${T}"
	mkdir -p "${XDG_CACHE_HOME}" "${XDG_CONFIG_HOME}" "${XDG_STATE_HOME}" || die

	# dev-util/ghidra does not install support/sleigh executable.
	edo bash "${BROOT}${GHIDRA_HOME}/support/sleigh" -a "${langdir}"

	local spec
	for spec in "${specs[@]}"; do
		[[ -f ${spec%.slaspec}.sla ]] || die "sleigh produced no .sla for ${spec}"
	done
}

# @ECLASS_VARIABLE: GHIDRA_EXT_TESTS
# @PRE_INHERIT
# @DEFAULT_UNSET
# @DESCRIPTION:
# If set, the extension's tests under src/test are compiled against the
# installed Ghidra and the built extension and run in src_test. Any value runs
# JUnit 4 tests from src/test/java. "junit5" runs JUnit 5 (Jupiter) tests
# instead, written in Java or Kotlin (src/test/java and src/test/kotlin); Kotlin
# tests also need dev-lang/kotlin-bin in BDEPEND.

# @ECLASS_VARIABLE: GHIDRA_EXT_TEST_EXCLUDE
# @DEFAULT_UNSET
# @DESCRIPTION:
# Paths under src/test/java (or src/test/kotlin) of test sources not to compile, for example tests
# built on Ghidra's integration test framework, which releases do not ship.

# @ECLASS_VARIABLE: GHIDRA_EXT_TEST_JARS
# @DEFAULT_UNSET
# @DESCRIPTION:
# Java packages (java-config names) whose jars the tests also need on their
# classpath. Add the matching test? ( dev-java/... ) to DEPEND in the ebuild.

# @ECLASS_VARIABLE: GHIDRA_EXT_TEST_CLASSPATH
# @DEFAULT_UNSET
# @DESCRIPTION:
# Extra colon-separated classpath entries for the tests, such as classes of a
# build-time tool the ebuild compiled itself.

# @FUNCTION: ghidra-extension_src_test
# @DESCRIPTION:
# Runs the extension's JUnit tests when GHIDRA_EXT_TESTS is set.
ghidra-extension_src_test() {
	[[ ${GHIDRA_EXT_TESTS} ]] || return 0
	local tests="${WORKDIR}/ghidra-extension-tests"
	local junit5=
	[[ ${GHIDRA_EXT_TESTS} == junit5 ]] && junit5=1

	local classpath junit
	classpath="$(_ghidra-extension_classpath)" || die
	if [[ ${junit5} ]]; then
		junit="$(java-pkg_getjars --build-only --with-dependencies junit-5)" || die
	else
		junit="$(java-pkg_getjars --build-only --with-dependencies junit-4)" || die
	fi
	classpath="lib/${GHIDRA_EXT_NAME}.jar:${junit}:${classpath}"
	if (( ${#GHIDRA_EXT_TEST_JARS[@]} )); then
		local extra
		extra="$(java-pkg_getjars --build-only --with-dependencies "$(IFS=,; echo "${GHIDRA_EXT_TEST_JARS[*]}")")" || die
		classpath="${extra}:${classpath}"
	fi
	[[ ${GHIDRA_EXT_TEST_CLASSPATH} ]] && classpath="${GHIDRA_EXT_TEST_CLASSPATH}:${classpath}"

	local dirs=() dir
	for dir in java kotlin; do
		[[ -d ${tests}/${dir} ]] && dirs+=( "${tests}/${dir}" )
	done
	(( ${#dirs[@]} )) || die "${ECLASS}: no tests under src/test"

	local sources=() source exclude excluded
	readarray -d '' sources < <(find "${dirs[@]}" \( -name '*.java' -o -name '*.kt' \) -print0)
	local kept=() java_sources=() kt_sources=()
	for source in "${sources[@]}"; do
		excluded=
		for exclude in "${GHIDRA_EXT_TEST_EXCLUDE[@]}"; do
			for dir in "${dirs[@]}"; do
				[[ ${source} == "${dir}/${exclude}" ]] && excluded=1
			done
		done
		[[ ${excluded} ]] && continue
		kept+=( "${source}" )
		if [[ ${source} == *.kt ]]; then
			kt_sources+=( "${source}" )
		else
			java_sources+=( "${source}" )
		fi
	done
	(( ${#kept[@]} )) || die "${ECLASS}: no test sources left to compile"

	local -x JAVA_PKG_WANT_SOURCE JAVA_PKG_WANT_TARGET
	JAVA_PKG_WANT_SOURCE="$(sed -n 's/^application\.java\.compiler=//p' \
		"${ESYSROOT}${GHIDRA_HOME}/Ghidra/application.properties")" || die
	JAVA_PKG_WANT_TARGET="${JAVA_PKG_WANT_SOURCE}"
	local classes="${T}/test-classes"
	if (( ${#kt_sources[@]} )); then
		local kotlin_lib="${ESYSROOT}${KOTLIN_HOME}/lib"
		classpath="${kotlin_lib}/kotlin-stdlib.jar:${kotlin_lib}/kotlin-test.jar:${classpath}"
		[[ ${junit5} ]] && classpath="${kotlin_lib}/kotlin-test-junit5.jar:${classpath}"
		# As for the main sources, kotlinc reads the Java tests too.
		edo kotlinc -classpath "${classpath}" -d "${classes}" -nowarn \
			"${kt_sources[@]}" "${java_sources[@]}"
		classpath="${classes}:${classpath}"
	fi
	if (( ${#java_sources[@]} )); then
		ejavac -d "${classes}" -encoding UTF-8 -proc:none -classpath "${classpath}" \
			"${java_sources[@]}"
	fi
	[[ -d ${tests}/resources ]] && { cp -r "${tests}/resources/." "${classes}" || die; }

	local -x JAVA_HOME XDG_CACHE_HOME="${T}/cache" XDG_CONFIG_HOME="${T}/config" XDG_STATE_HOME="${T}/state"
	local -x _JAVA_OPTIONS="-Djava.io.tmpdir=${T} -Djava.awt.headless=true"
	JAVA_HOME="$(java-config -O)" || die
	mkdir -p "${XDG_CACHE_HOME}" "${XDG_CONFIG_HOME}" "${XDG_STATE_HOME}" || die

	if [[ ${junit5} ]]; then
		edo java -cp "${classes}:${classpath}" org.junit.platform.console.ConsoleLauncher \
			execute --disable-banner --fail-if-no-tests --scan-classpath "${classes}"
		return
	fi

	# The test classes are the sources that declare a @Test method.
	local test_classes=() name
	for source in "${java_sources[@]}"; do
		grep -q '@Test' "${source}" || continue
		name=${source#"${tests}/java/"}
		name=${name%.java}
		test_classes+=( "${name//\//.}" )
	done
	edo java -cp "${classes}:${classpath}" org.junit.runner.JUnitCore "${test_classes[@]}"
}

# @FUNCTION: ghidra-extension_src_install
# @DESCRIPTION:
# Installs the whole extension tree under the Ghidra installation's extension
# directory, using upstream's module name.
ghidra-extension_src_install() {
	[[ ${GHIDRA_EXT_NAME} ]] || die "${ECLASS}: GHIDRA_EXT_NAME must be set"

	insinto "${GHIDRA_HOME}/Ghidra/Extensions/${GHIDRA_EXT_NAME}"
	doins -r ./*
}

_GHIDRA_EXTENSION_ECLASS=1
fi
