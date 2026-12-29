#!/usr/bin/env bash
# Apply required OrangeFox 12.1 / Linux 3.10.65 compatibility patches for Samsung Galaxy J3 (2016) SM-J320H (j3x3g)
set -euo pipefail

FOX_ROOT="${1:-$PWD}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

apply_patch() {
    local rel_repo="$1"
    local patch_file="$2"
    local target_dir="$FOX_ROOT/$rel_repo"

    if [ ! -d "$target_dir" ]; then
        echo "[ERROR] Target directory not found: $target_dir" >&2
        exit 1
    fi

    echo "[PATCH] Applying $(basename "$patch_file") -> $rel_repo"
    if git -C "$target_dir" apply --reverse --check "$patch_file" 2>/dev/null; then
        echo "        Already applied, skipping."
    else
        git -C "$target_dir" apply --whitespace=nowarn "$patch_file"
        echo "        Applied cleanly."
    fi
}

apply_patch "bootable/recovery"    "$SCRIPT_DIR/patches/bootable_recovery.patch"
apply_patch "packages/modules/adb" "$SCRIPT_DIR/patches/packages_modules_adb.patch"
apply_patch "frameworks/native"    "$SCRIPT_DIR/patches/frameworks_native.patch"
apply_patch "system/core"          "$SCRIPT_DIR/patches/system_core.patch"
apply_patch "vendor/recovery"      "$SCRIPT_DIR/patches/vendor_recovery.patch"

AVATAR_SRC="$SCRIPT_DIR/assets/maintainer.png"
AVATAR_DST="$FOX_ROOT/bootable/recovery/gui/theme/portrait_hdpi/images/Default/About/maintainer.png"
if [ -f "$AVATAR_SRC" ] && [ -d "$(dirname "$AVATAR_DST")" ]; then
    cp -f "$AVATAR_SRC" "$AVATAR_DST"
    echo "[ASSET] Installed maintainer avatar -> bootable/recovery/gui/theme/portrait_hdpi/images/Default/About/maintainer.png"
fi

echo "[DONE] All OrangeFox 12.1 patches for j3x3g applied successfully."
