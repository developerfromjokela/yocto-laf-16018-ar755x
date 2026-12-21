#!/bin/bash
# Fix compilation issues on aarch64
set -euo pipefail

BASE="meta-swi/common"
GCC_DIR="$BASE/recipes-devtools/gcc"
LEGATO_DIR="$BASE/recipes-legato/legato-af"

if [ ! -d "meta-swi" ]; then
    echo "ERROR: meta-swi/ not found in the current directory ($(pwd))." >&2
    echo "cd to the directory that contains meta-swi/ and re-run." >&2
    exit 1
fi

mkdir -p "$GCC_DIR" "$LEGATO_DIR"

# Fix 1: gcc 4.7.2's bundled config.sub/config.guess (from 2012) don't
# recognize an aarch64 build host ("Invalid configuration `aarch64-linux'").
# Replace them with Yocto's current gnu-config versions before configuring.
# Needed by every gcc-4.7-based recipe in this layer.
cat > "$GCC_DIR/gcc-aarch64-host.inc" <<'EOF'
DEPENDS += "gnu-config-native"

do_configure_prepend() {
    # gcc 4.7.2's config.sub/config.guess don't know aarch64; use Yocto's current ones
    for f in config.sub config.guess; do
        find ${S} -name $f -type f -exec cp -f ${STAGING_DATADIR_NATIVE}/gnu-config/$f {} \;
    done
}
EOF

for recipe in libgcc gcc-runtime gcc-cross gcc-cross-initial gcc gcc-crosssdk gcc-crosssdk-initial gcc-cross-canadian; do
    cat > "$GCC_DIR/${recipe}_4.7.bbappend" <<'EOF'
require ${THISDIR}/gcc-aarch64-host.inc
EOF
done

# Fix 2: Legato's mk tools (mkTools) assume x86's signed `char`. Built
# natively on an aarch64 host (where char is unsigned by default), the
# lexer misreads EOF and fails with "Unexpected non-printable character".
# Force -fsigned-char when compiling mkTools.
read -r -d '' SIGNED_CHAR_FIX <<'EOF' || true
do_compile_prepend() {
    # mkTools relies on x86's signed char; force it on aarch64 hosts
    for g in $(find ${WORKDIR} -name ninja-generator -path "*mkTools*"); do
        sed -i '/fsigned-char/! s/-std=c++0x/-std=c++0x -fsigned-char/' "$g"
    done
}
EOF

echo "$SIGNED_CHAR_FIX" > "$LEGATO_DIR/legato-tools_git.bbappend"
echo "$SIGNED_CHAR_FIX" > "$LEGATO_DIR/legato-af_git.bbappend"

echo "Done!"
