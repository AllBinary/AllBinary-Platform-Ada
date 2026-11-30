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

echo "Ada units compiled: ${#objects[@]}"
if [ "${#failures[@]}" -gt 0 ]; then
    echo "Ada build failures: ${#failures[@]}" >&2
    printf '  %s\n' "${failures[@]}" >&2
    if [ "$fail_on_error" = "true" ]; then
        exit 1
    fi
fi
exit 0
