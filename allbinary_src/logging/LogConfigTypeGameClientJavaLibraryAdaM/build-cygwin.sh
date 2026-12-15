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

# Ada s30: the s25 resumable mode (was the scratch variant adaint/bcinc/build-cygwin-inc.sh, used for the SWT module whose
# ~5000 units do not compile within one 55 minute part) is part of the one final script.
# ADA_PERSIST_DIR=<dir outside target>: the object folder lives there, so "mvn clean" keeps it. Every pass chops all
# sources into <dir>/new and generates the parent packages; when the chopped module and dependency units are byte
# identical to the kept ones (diff -r), the kept split folders (with their old time stamps), the compiled objects of the
# units whose compile finished with status 0 and the static initializer check folder (gnatmake objects) are reused, and
# only units without a finished compile are compiled. Any difference moves the whole kept folder set to <dir>/trash_<time>
# and the pass starts from nothing. Without ADA_PERSIST_DIR (every module build of the poms) nothing is kept or reused.
persist_mode=false
if [ -n "${ADA_PERSIST_DIR:-}" ]; then
    persist_mode=true
    object_dir="$(cygpath -u "$ADA_PERSIST_DIR")"
fi

split_dir="$object_dir/split"
dependency_split_dir="$object_dir/split-dependencies"
compiled_dir="$object_dir/compiled"

if [ "$persist_mode" = "true" ]; then
    kept_split_dir="$split_dir"
    kept_dependency_split_dir="$dependency_split_dir"
    persist_trash="$object_dir/trash_$(date +%Y%m%d_%H%M%S)"
    if [ -d "$object_dir/new" ]; then
        mkdir -p "$persist_trash"
        mv "$object_dir/new" "$persist_trash/new_old"
    fi
    split_dir="$object_dir/new/split"
    dependency_split_dir="$object_dir/new/split-dependencies"
    mkdir -p "$split_dir" "$dependency_split_dir" "$compiled_dir" "$archive_dir" "$ada_output_dir"
else
    rm -rf "$split_dir" "$dependency_split_dir" "$compiled_dir"
    mkdir -p "$split_dir" "$dependency_split_dir" "$compiled_dir" "$archive_dir" "$ada_output_dir"
fi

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

persist_reuse=false
declare -A persist_changed=()
if [ "$persist_mode" = "true" ]; then
    # s25b: body-only changes. When the dependency units are identical and the module differs only in existing .adb files
    # (no spec changed, no unit added or removed), the changed bodies are copied over the kept ones (only they get a new time
    # stamp, so gnatmake of the static initializer check recompiles only them) and only they are compiled again. Without
    # cross-unit inlining (no -gnatn) a body change does not change any other unit's object.
    persist_module_diff=""
    persist_body_only=false
    if [ -d "$kept_split_dir" ] && [ -d "$kept_dependency_split_dir" ] && diff -rq "$dependency_split_dir" "$kept_dependency_split_dir" > /dev/null 2>&1; then
        persist_module_diff="$(diff -rq "$split_dir" "$kept_split_dir" 2>&1)"
        persist_body_only=true
        while IFS= read -r persist_line; do
            [ -z "$persist_line" ] && continue
            case "$persist_line" in
                "Files "*".adb and "*".adb differ") ;;
                *) persist_body_only=false ;;
            esac
        done <<< "$persist_module_diff"
    fi
    if [ "$persist_body_only" = "true" ]; then
        persist_reuse=true
        persist_count=0
        while IFS= read -r persist_line; do
            [ -z "$persist_line" ] && continue
            persist_new="${persist_line#Files }"
            persist_new="${persist_new%% and *}"
            persist_name="$(basename "$persist_new")"
            cp "$persist_new" "$kept_split_dir/$persist_name"
            persist_changed["$kept_split_dir/$persist_name"]=1
            persist_count=$((persist_count + 1))
        done <<< "$persist_module_diff"
        mkdir -p "$persist_trash"
        mv "$object_dir/new" "$persist_trash/new_compared"
        echo "Ada incremental: dependency units and specs identical, ${persist_count} changed bodies copied, reusing $object_dir"
    else
        mkdir -p "$persist_trash"
        for kept in split split-dependencies compiled compile-logs static-initializer-check; do
            [ -e "$object_dir/$kept" ] && mv "$object_dir/$kept" "$persist_trash/$kept"
        done
        mv "$split_dir" "$kept_split_dir"
        mv "$dependency_split_dir" "$kept_dependency_split_dir"
        mv "$object_dir/new" "$persist_trash/new_empty"
        mkdir -p "$compiled_dir"
        echo "Ada incremental: new or changed units, starting from nothing (old folders in $persist_trash)"
    fi
    split_dir="$kept_split_dir"
    dependency_split_dir="$kept_dependency_split_dir"
fi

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
if [ "$persist_mode" != "true" ]; then
    rm -rf "$compile_log_dir"
fi
mkdir -p "$compile_log_dir"
running=0
reused_units=0
for index in "${!units[@]}"; do
    if [ "$persist_reuse" = "true" ] && [ -z "${persist_changed[${units[$index]}]:-}" ] && [ "$(cat "$compile_log_dir/$index.status" 2> /dev/null)" = "0" ] && [ -f "$compiled_dir/$(basename "${units[$index]%.*}").o" ]; then
        reused_units=$((reused_units + 1))
        continue
    fi
    (cd "$compiled_dir" && gcc -c "$ada_standard" "${compiler_flags[@]}" -I"$split_dir" -I"$dependency_split_dir" "${units[$index]}" > "$compile_log_dir/$index.log" 2>&1; echo $? > "$compile_log_dir/$index.status") &
    running=$((running + 1))
    if [ "$running" -ge "$compile_jobs" ]; then
        wait -n 2> /dev/null || wait
        running=$((running - 1))
    fi
done
wait
[ "$persist_mode" = "true" ] && echo "Ada incremental: ${reused_units} of ${#units[@]} units reused from an earlier pass"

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
# Ada s30: each generation of the check program gets a new random key that only its main subprogram prints, after every
# initializer ran. The run is done once (no retry); its standard output, CR stripped, must END with exactly the two lines
# "Ada static initializers run: N (K left an exception)" and "Ada static initializer check key: <key>", and it must exit 0.
# So an initializer that exits the program (even with status 0), prints a count line of its own, crashes or hangs fails the
# module. A dependency closure that can not be linked (some initializers could not run) also fails the module now; the
# check can not be switched off.
if [ "${#failures[@]}" -eq 0 ]; then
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
        # Ada s30: every generation writes a new main with a new key; the Maven build runs clean first, so the check folder
        # starts empty (gnatmake rebuilds the main because its source changed in any case)
        mkdir -p "$static_dir"
        static_key="$(od -An -N16 -tx1 /dev/urandom 2> /dev/null | tr -d ' \n')"
        if [ "${#static_key}" -ne 32 ]; then
            failures+=("static initializer check: no random key (od /dev/urandom)")
            static_key="none"
        fi
        {
            for static_unit in "${static_units[@]}"; do
                echo "with $static_unit;"
            done
            echo "with AllBinary_Java;"
            echo "with Ada.Strings;"
            echo "with Ada.Strings.Fixed;"
            echo "with Ada.Text_IO;"
            echo "with GNAT.OS_Lib;"
            echo "--  Generated by build-cygwin.sh: elaborating the withed packages runs their Java static initializers"
            echo "procedure Ada_Static_Initializer_Check is"
            echo "   Run_Count : constant Natural := AllBinary_Java.Java_Static_Initializers_Run;"
            echo "   Failed_Count : constant Natural := AllBinary_Java.Java_Static_Initializers_Failed;"
            echo "begin"
            echo "   Ada.Text_IO.Put_Line (\"Ada static initializer check: ${#static_units[@]} classes of this module withed, the count is the closure\");"
            echo "   Ada.Text_IO.Put_Line (\"Ada static initializers run: \" & Ada.Strings.Fixed.Trim (Natural'Image (Run_Count), Ada.Strings.Left) & \" (\" & Ada.Strings.Fixed.Trim (Natural'Image (Failed_Count), Ada.Strings.Left) & \" left an exception)\");"
            echo "   Ada.Text_IO.Put_Line (\"Ada static initializer check key: $static_key\");"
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
                # Ada s29: the retries also run with -j (a serial retry over a ~1800 unit closure took > 30 min, DamageGame)
                (cd "$static_dir" && gnatmake -q -j"$compile_jobs" "$ada_standard" -gnatE -gnatws -I"$split_dir" -I"$dependency_split_dir" ada_static_initializer_check.adb > "$static_dir/gnatmake.log" 2>&1) && return 0
                static_spec="$(grep -m 1 -oE 'cannot generate code for file [^ ]+\.ads' "$static_dir/gnatmake.log")"
                static_spec="${static_spec##* }"
                [ -n "$static_spec" ] || return 1
                static_body="${static_spec%.ads}.adb"
                if [ -f "$split_dir/$static_body" ]; then
                    static_body="$split_dir/$static_body"
                elif [ -f "$dependency_split_dir/$static_body" ]; then
                    static_body="$dependency_split_dir/$static_body"
                else
                    return 1
                fi
                # Ada s29: under -j gnatmake can leave its own ALI of the body and still stop on the spec, so the old
                # "ALI exists = give up" guard is now "this body was already compiled here once = give up"
                [ -f "$static_dir/limited-with-bodies.txt" ] && grep -qxF "$static_body" "$static_dir/limited-with-bodies.txt" && return 1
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
                # Ada s30: not every static initializer can run, so the module fails (was: reported as SKIPPED)
                echo "Ada static initializers FAILED: the dependency closure is incomplete: $static_missing" >&2
                failures+=("static initializer check: the dependency closure is incomplete: $static_missing")
            else
                failures+=("static initializer check: gnatmake failed (see $static_dir/gnatmake.log)")
            fi
        else
            static_output="$(cd "$static_dir" && timeout "${ADA_STATIC_INITIALIZER_TIMEOUT:-300}" ./ada_static_initializer_check.exe 2> "$static_dir/stderr.log")"
            static_status=$?
            [ -s "$static_dir/stderr.log" ] && cat "$static_dir/stderr.log" >&2
            echo "$static_output"
            # Ada s30: CR stripped, the last two lines must be exactly the count line and this generation's key line
            static_lines="$(printf '%s\n' "$static_output" | tr -d '\r')"
            static_count_line="$(printf '%s\n' "$static_lines" | tail -n 2 | head -n 1)"
            static_key_line="$(printf '%s\n' "$static_lines" | tail -n 1)"
            if [ "$static_status" -ne 0 ]; then
                failures+=("static initializer check: exit status $static_status")
            elif [ "$static_key_line" != "Ada static initializer check key: $static_key" ]; then
                failures+=("static initializer check: the last line is not this generation's key line (an initializer exited, crashed or printed after the main)")
            elif ! printf '%s\n' "$static_count_line" | grep -qxE 'Ada static initializers run: [0-9]+ \([0-9]+ left an exception\)'; then
                failures+=("static initializer check: the line before the key line is not the count line")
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
