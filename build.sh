This Source Code is licensed under the Mozilla Public License version 2.0.
See the LICENSE file in the project root for full license information.
----------------------------------------------------------------------------

#!/bin/sh
# Advanced Modular Build System - Entry Point

# --- Configuration ---
COMPONENTS_DIR="components"
BUILDER_COMP="core.tools.builder"

# Sandbox/Chroot settings (used by core.tools.builder)
SBOX_DIR="sandbox"
SBOX_BASE_ROOTFS="core.tools.alpine"
SBOX_INSTALL_SCRIPT="core.tools.alpine/alpine-chroot-install"

# --- Sandbox Init Defaults ---
SBOX_INSTALL_ARCH="auto"
SBOX_INSTALL_ALPINE_BRANCH="stable"
SBOX_INSTALL_CHROOT_DIR="$(pwd)/$SBOX_DIR/$SBOX_BASE_ROOTFS"
SBOX_INSTALL_BIND_DIRS="$(pwd):/app:ro"
SBOX_KEEP_VARS="ARCH CI QEMU_EMULATOR TRAVIS_.*."
SBOX_INSTALL_ALPINE_MIRROR="http://dl-cdn.alpinelinux.org/alpine"
SBOX_INSTALL_ALPINE_PACKAGES="build-base ca-certificates ssl_client"
SBOX_ALPINE_EXTRA_REPOS=""
SBOX_TEMP_DIR="/tmp/sandbox"
SBOX_INSTALL_ALPINE_APK_TOOLS_URI="https://gitlab.alpinelinux.org/api/v4/projects/5/packages/generic/v2.14.7/x86_64/apk.static"
SBOX_INSTALL_ALPINE_APK_TOOLS_SHA256="bdd044e0fd6cc388c5e571e1093efa5f35f7767cc5aa338b0a2576a429009a62"

# Build parameters
VARIANT=${1:-debug}
OUTPUT=${2:-memu}
COMPS="core.common.generic core.endian.generic core.memory.generic core.parser.generic core.orchestrator.generic core.mips32.generic core.main.generic core.linker.generic"
BUILD_DIR="./build_out"

# --- Execution ---

# Load Builder
BUILDER_SCRIPT="./$COMPONENTS_DIR/$BUILDER_COMP/core_build.sh"
if [ ! -f "$BUILDER_SCRIPT" ]; then
    echo "Error: Builder $BUILDER_COMP not found at $BUILDER_SCRIPT"
    exit 1
fi
. "$BUILDER_SCRIPT"

# Handle --init and flags
if [ "$1" = "--init" ]; then
    # Pass all other arguments as flags to builder_init
    shift
    builder_init "$@"
    exit 0
fi

# Check if initialized
if [ ! -d "$SBOX_DIR/$SBOX_BASE_ROOTFS" ]; then
    echo "Error: Build system is not initialized."
    echo "Please run: $0 --init [options]"
    echo "Available options: -a (arch), -b (branch), -d (dir), -i (bind), -k (vars), -m (mirror), -p (packages), -r (repos), -t (temp)"
    echo "Note: Available flags may differ if you changed the builder component (BUILDER_COMP or BUILDER_SCRIPT)."
    exit 1
fi

mkdir -p "$BUILD_DIR"

# Run build process
builder_run "$VARIANT" "$OUTPUT" "$COMPS" "$BUILD_DIR"

echo "Build Process Completed Successfully."
