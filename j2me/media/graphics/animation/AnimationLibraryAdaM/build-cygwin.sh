#!/usr/bin/env bash

# Builds the generated Ada sources with the Cygwin GNAT toolchain.
# The ADA converter generates .adb files that contain only the package body.
# The ADS converter generates .ads files that contain only the package spec.
# gnatchop renames both to GNAT unit file names. Java annotations and interfaces have no body so their .adb files only have comments and are skipped.

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
object_dir="$(cygpath -u "$2")"
archive_dir="$(cygpath -u "$3")"
ada_output_dir="$(cygpath -u "$4")"
archive="$archive_dir/lib$5.a"
ada_standard="$6"
read -r -a compiler_flags <<< "$7"
fail_on_error="$8"
shift 8

split_dir="$object_dir/split"
dependency_split_dir="$object_dir/split-dependencies"
compiled_dir="$object_dir/compiled"

rm -rf "$split_dir" "$dependency_split_dir" "$compiled_dir"
mkdir -p "$split_dir" "$dependency_split_dir" "$compiled_dir" "$archive_dir" "$ada_output_dir"

failures=()

# gnatchop works with GNAT-TEMP files in its current directory. Each build chops in its own directory so builds that
# run at the same time do not share them.
chop_dir="$object_dir/chop"
mkdir -p "$chop_dir"

# Chops one source and checks that every file gnatchop lists was written. A chop that reports success without
# writing a unit such as javax-microedition-lcdui-ticker_package.ads is retried.
chop_source() {
    local output_dir="$1"
    local source="$2"
    local attempt
    local listing
    local file
    local missing
    for attempt in 1 2 3; do
        if ! listing="$(cd "$chop_dir" && gnatchop -w -r "$ada_standard" "$source" "$output_dir" 2>&1)"; then
            echo "gnatchop failed: $source" >&2
            echo "$listing" >&2
            failures+=("gnatchop $source")
            return
        fi
        missing=""
        while IFS= read -r file; do
            file="${file#"${file%%[![:space:]]*}"}"
            [ -z "$file" ] && continue
            # Only a Windows path is converted because cygpath -u breaks a long path such as one of 250 characters
            case "$file" in
                [A-Za-z]:*) file="$(cygpath -u "$file")" ;;
            esac
            [ -f "$file" ] || missing="$missing $file"
        done < <(printf '%s\n' "$listing" | grep -E '^[[:space:]]+[^[:space:]]')
        if [ -z "$missing" ]; then
            return
        fi
        echo "gnatchop attempt $attempt did not write:$missing" >&2
    done
    failures+=("gnatchop $source did not write:$missing")
}

# Chops all sources of one directory and extension with ONE gnatchop run (one process per file took most of the build:
# about 310 runs for the runtime, the jsinterop stubs and ada-dependencies). gnatchop handles the files in the given
# order like the one file runs did, and every file it lists must have been written. When the run fails or misses a
# file, each source is chopped alone again with chop_source (same retries and failure records as before).
# ADA_CHOP_BATCH=false chops one file per run as before.
chop_batch() {
    local output_dir="$1"
    shift
    local listing
    local file
    local missing=""
    if [ "${ADA_CHOP_BATCH:-true}" != "false" ] && listing="$(cd "$chop_dir" && gnatchop -w -r "$ada_standard" "$@" "$output_dir" 2>&1)"; then
        while IFS= read -r file; do
            file="${file#"${file%%[![:space:]]*}"}"
            [ -z "$file" ] && continue
            case "$file" in
                [A-Za-z]:*) file="$(cygpath -u "$file")" ;;
            esac
            [ -f "$file" ] || missing="$missing $file"
        done < <(printf '%s\n' "$listing" | grep -E '^[[:space:]]+[^[:space:]]')
        [ -z "$missing" ] && return
        echo "gnatchop batch did not write:$missing (chopping one file at a time)" >&2
    elif [ "${ADA_CHOP_BATCH:-true}" != "false" ]; then
        echo "gnatchop batch failed (chopping one file at a time)" >&2
    fi
    for file in "$@"; do
        chop_source "$output_dir" "$file"
    done
}

chop_sources() {
    local output_dir="$1"
    local input_dir="$2"
    local extension
    local source
    local sources
    for extension in adb ads; do
        sources=()
        while IFS= read -r -d '' source; do
            if ! grep -qvE '^[[:space:]]*(--.*)?$' "$source"; then
                continue
            fi
            sources+=("$source")
        done < <(find "$input_dir" -type f -name "*.$extension" -print0 | sort -z)
        [ "${#sources[@]}" -gt 0 ] && chop_batch "$output_dir" "${sources[@]}"
    done
}

# Dependencies such as the AllBinary_Java runtime and jsinterop annotations are only used for compiling against
for dependency_dir in "$@"; do
    dependency_dir="$(cygpath -u "$dependency_dir")"
    if [ -d "$dependency_dir" ]; then
        chop_sources "$dependency_split_dir" "$dependency_dir"
    else
        echo "Warning: Ada dependency source directory does not exist: $dependency_dir" >&2
    fi
done

chop_sources "$split_dir" "$source_dir"

# Java packages become Ada parent packages such as org.allbinary.logic so generate any parent package that does not exist
while IFS= read -r -d '' spec; do
    unit="$(basename "$spec" .ads)"
    parent="${unit%-*}"
    while [ "$parent" != "$unit" ]; do
        if [ ! -f "$split_dir/$parent.ads" ] && [ ! -f "$dependency_split_dir/$parent.ads" ]; then
            parent_name="${parent//-/.}"
            printf 'package %s is\nend %s;\n' "$parent_name" "$parent_name" > "$dependency_split_dir/$parent.ads"
        fi
        unit="$parent"
        parent="${unit%-*}"
    done
done < <(find "$split_dir" "$dependency_split_dir" -type f -name '*.ads' -print0)

# Compile the body when it exists otherwise the spec. The units only read the split specs, so they are compiled in
# parallel (ADA_COMPILE_JOBS, default the processor count up to 8; 1 compiles one at a time). Each compile's messages are
# kept and shown in the unit order afterwards, and objects/failures are recorded in that order, as the serial loop did.
units=()
while IFS= read -r -d '' spec; do
    body="${spec%.ads}.adb"
    if [ -f "$body" ]; then
        units+=("$body")
    else
        units+=("$spec")
    fi
done < <(find "$split_dir" -type f -name '*.ads' -print0 | sort -z)

while IFS= read -r -d '' body; do
    if [ ! -f "${body%.adb}.ads" ]; then
        units+=("$body")
    fi
done < <(find "$split_dir" -type f -name '*.adb' -print0 | sort -z)

compile_jobs="${ADA_COMPILE_JOBS:-$(nproc 2> /dev/null || echo 1)}"
[ "$compile_jobs" -gt 8 ] 2> /dev/null && compile_jobs=8
[ "$compile_jobs" -ge 1 ] 2> /dev/null || compile_jobs=1
compile_log_dir="$object_dir/compile-logs"
rm -rf "$compile_log_dir"
mkdir -p "$compile_log_dir"
running=0
for index in "${!units[@]}"; do
    (cd "$compiled_dir" && gcc -c "$ada_standard" "${compiler_flags[@]}" -I"$split_dir" -I"$dependency_split_dir" "${units[$index]}" > "$compile_log_dir/$index.log" 2>&1; echo $? > "$compile_log_dir/$index.status") &
    running=$((running + 1))
    if [ "$running" -ge "$compile_jobs" ]; then
        wait -n 2> /dev/null || wait
        running=$((running - 1))
    fi
done
wait

objects=()
for index in "${!units[@]}"; do
    source="${units[$index]}"
    cat "$compile_log_dir/$index.log" >&2
    if [ "$(cat "$compile_log_dir/$index.status" 2> /dev/null)" = "0" ]; then
        objects+=("$compiled_dir/$(basename "${source%.*}").o")
    else
        failures+=("compile $source")
    fi
done

rm -f "$archive"
if [ "${#objects[@]}" -gt 0 ]; then
    ar rcs "$archive" "${objects[@]}"
    cp "$compiled_dir"/*.ali "$archive_dir"/ 2> /dev/null || true
fi
cp "$split_dir"/. "$ada_output_dir"/ -R

# Static initializer check (Teal/Hare clinit precedent). A Java class with static field initializers or static blocks
# runs them when its package body is elaborated (AllBinary_Java.Java_Static_Initializer_Run). When every unit compiled,
# a main program that withs each such package of this module is built with gnatmake against the split sources (the
# closure is compiled in the check folder with dynamic elaboration checks, -gnatE, because Java class initialization
# cycles are legal; an access before elaboration raises Program_Error, which is reported like any exception) and run,
# so every static initializer of the module executes. An exception one leaves is reported on standard error and counted;
# like Java's ExceptionInInitializerError it does not stop the others. The build fails when the program does not build,
# crashes, hangs (ADA_STATIC_INITIALIZER_TIMEOUT seconds, default 300) or does not print its final count line.
# ADA_STATIC_INITIALIZER_CHECK=false skips it.
if [ "${ADA_STATIC_INITIALIZER_CHECK:-true}" = "true" ] && [ "${#failures[@]}" -eq 0 ]; then
    static_units=()
    while IFS= read -r -d '' body; do
        if grep -q 'AllBinary_Java.Java_Static_Initializer_Run (' "$body"; then
            static_unit="$(grep -m 1 -oE '^package body [A-Za-z0-9_.]+' "$body")"
            static_unit="${static_unit#package body }"
            [ -n "$static_unit" ] && static_units+=("$static_unit")
        fi
    done < <(find "$split_dir" -type f -name '*.adb' -print0 | sort -z)
    if [ "${#static_units[@]}" -gt 0 ]; then
        static_dir="$object_dir/static-initializer-check"
        mkdir -p "$static_dir"
        {
            for static_unit in "${static_units[@]}"; do
                echo "with $static_unit;"
            done
            echo "with AllBinary_Java;"
            echo "with Ada.Text_IO;"
            echo "with GNAT.OS_Lib;"
            echo "--  Generated by build-cygwin.sh: elaborating the withed packages runs their Java static initializers"
            echo "procedure Ada_Static_Initializer_Check is"
            echo "begin"
            echo "   Ada.Text_IO.Put_Line (\"Ada static initializers run:\" & Natural'Image (AllBinary_Java.Java_Static_Initializers_Run) & \" (closure; ${#static_units[@]} classes of this module withed,\" & Natural'Image (AllBinary_Java.Java_Static_Initializers_Failed) & \" left an exception)\");"
            echo "   Ada.Text_IO.Flush;"
            echo "   --  Threads a static initializer started are not waited for"
            echo "   GNAT.OS_Lib.OS_Exit (0);"
            echo "end Ada_Static_Initializer_Check;"
        } > "$static_dir/ada_static_initializer_check.adb"
        # gnatmake compiles the spec of a unit it first meets through a "limited with" on its own and then reports
        # "cannot generate code for file X.ads (package spec)" although X.adb exists (seen with and without -j: TempMIDP
        # OpenGLESGraphics, root NoHardware ABHashtable). When the parallel run fails, gnatmake runs again without -j (the
        # objects it made are kept, so only the rest is compiled); each time it stops on such a spec whose body exists in
        # the split folders, that body is compiled into the check folder (its up to date ALI then covers the spec) and
        # gnatmake runs again. Only the last result counts; a spec without any body stays a closure gap (SKIPPED below).
        static_gnatmake() {
            (cd "$static_dir" && gnatmake -q -j"$compile_jobs" "$ada_standard" -gnatE -gnatws -I"$split_dir" -I"$dependency_split_dir" ada_static_initializer_check.adb > "$static_dir/gnatmake-parallel.log" 2>&1) && return 0
            local static_tries=0 static_spec static_body
            while [ "$static_tries" -lt 300 ]; do
                (cd "$static_dir" && gnatmake -q "$ada_standard" -gnatE -gnatws -I"$split_dir" -I"$dependency_split_dir" ada_static_initializer_check.adb > "$static_dir/gnatmake.log" 2>&1) && return 0
                static_spec="$(grep -m 1 -oE 'cannot generate code for file [^ ]+\.ads' "$static_dir/gnatmake.log")"
                static_spec="${static_spec##* }"
                [ -n "$static_spec" ] || return 1
                [ -f "$static_dir/${static_spec%.ads}.ali" ] && return 1
                static_body="${static_spec%.ads}.adb"
                if [ -f "$split_dir/$static_body" ]; then
                    static_body="$split_dir/$static_body"
                elif [ -f "$dependency_split_dir/$static_body" ]; then
                    static_body="$dependency_split_dir/$static_body"
                else
                    return 1
                fi
                (cd "$static_dir" && gcc -c "$ada_standard" -gnatE -gnatws -I"$split_dir" -I"$dependency_split_dir" -I- "$static_body" >> "$static_dir/gnatmake.log" 2>&1) || return 1
                echo "$static_body" >> "$static_dir/limited-with-bodies.txt"
                static_tries=$((static_tries + 1))
            done
            return 1
        }
        if ! static_gnatmake; then
            tail -n 40 "$static_dir/gnatmake.log" >&2
            # A body of a dependency can with a unit of one of its own optional dependencies, which are not transitive, so
            # this module does not have it (the units of this module already compiled). Then the program can not be linked:
            # the check is reported as skipped with the missing files (a provider dependency in the pom fixes it), not failed.
            # A spec that needs a body no module has ("cannot generate code for file X.ads (package spec)") is reported the
            # same way. Any other error fails the build.
            static_missing="$( (grep -oE 'error: file "[^"]+" not found' "$static_dir/gnatmake.log"; grep -oE 'cannot generate code for file [^ ]+' "$static_dir/gnatmake.log") | sort -u | tr '\n' ' ')"
            if [ -n "$static_missing" ] && ! grep -E ': error: ' "$static_dir/gnatmake.log" | grep -vE 'error: file "[^"]+" not found' | grep -vq '" depends on "'; then
                echo "Ada static initializers SKIPPED: the dependency closure is incomplete: $static_missing"
            else
                failures+=("static initializer check: gnatmake failed (see $static_dir/gnatmake.log)")
            fi
        else
            static_output="$(cd "$static_dir" && timeout "${ADA_STATIC_INITIALIZER_TIMEOUT:-300}" ./ada_static_initializer_check.exe 2> "$static_dir/stderr.log")"
            static_status=$?
            [ -s "$static_dir/stderr.log" ] && cat "$static_dir/stderr.log" >&2
            echo "$static_output"
            if [ "$static_status" -ne 0 ] || ! printf '%s\n' "$static_output" | grep -q '^Ada static initializers run:'; then
                failures+=("static initializer check: exit status $static_status without the final count line")
            fi
        fi
    else
        echo "Ada static initializers run: 0 (no class of this module has one)"
    fi
fi

echo "Ada units compiled: ${#objects[@]}"
if [ "${#failures[@]}" -gt 0 ]; then
    echo "Ada build failures: ${#failures[@]}" >&2
    printf '  %s\n' "${failures[@]}" >&2
    if [ "$fail_on_error" = "true" ]; then
        exit 1
    fi
fi
exit 0
