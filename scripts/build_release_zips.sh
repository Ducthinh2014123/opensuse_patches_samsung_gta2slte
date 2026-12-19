#!/usr/bin/env bash
set -euo pipefail

# Build lightweight flashable .zip kernel/driver patch releases for SM-T385 (gta2slte).
# Produces all 3 release variants + SHA256SUMS.txt:
#   - gta2slte-ubuntu-<version>.zip      (Standard / Full)
#   - gta2slte-ubuntu-<version>.bug.zip  (Reduced / Debug)
#   - gta2slte-ubuntu-<version>.1.zip    (Extended / Extras)

VERSION=""
KERNEL=""
DTB=""
BOOT_IMG=""
MODULES_DIR=""
HIFI_CONF=""
OUT_DIR="./dist"
BUG_NOTE="Debug/reduced variant — document disabled features in GitHub release notes."
EXT_NOTE="Extended variant — includes optional extras/tweaks on top of the standard release."

usage() {
    cat << EOF
Usage: $0 --version <vX.Y.Z-beta.N> --kernel <Image.gz> --dtb <file.dtb> [options]

Options:
  --version <tag>       Release version tag (e.g. v0.1.0-beta.1)
  --kernel <path>       Path to Image.gz (or Image.gz-dtb)
  --dtb <path>          Path to msm8917-samsung-gta2slte.dtb
  --boot-img <path>     Optional Android boot.img for Recovery boot partition flashing
  --modules <dir>       Optional kernel modules directory (lib/modules/<kver>)
  --hifi <path>         Optional ALSA UCM HiFi.conf
  --out <dir>           Output directory (default: ./dist)
  --bug-note <text>     Notes written to .bug RELEASE_INFO.txt
  --ext-note <text>     Notes written to .1 RELEASE_INFO.txt
EOF
    exit 1
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --version)  VERSION="$2"; shift 2 ;;
        --kernel)   KERNEL="$2"; shift 2 ;;
        --dtb)      DTB="$2"; shift 2 ;;
        --boot-img) BOOT_IMG="$2"; shift 2 ;;
        --modules)  MODULES_DIR="$2"; shift 2 ;;
        --hifi)     HIFI_CONF="$2"; shift 2 ;;
        --out)      OUT_DIR="$2"; shift 2 ;;
        --bug-note) BUG_NOTE="$2"; shift 2 ;;
        --ext-note) EXT_NOTE="$2"; shift 2 ;;
        -h|--help)  usage ;;
        *) echo "Unknown argument: $1"; usage ;;
    esac
done

if [[ -z "$VERSION" || -z "$KERNEL" || -z "$DTB" ]]; then
    echo "ERROR: --version, --kernel, and --dtb are required."
    usage
fi
[[ -f "$KERNEL" ]] || { echo "ERROR: kernel not found: $KERNEL"; exit 1; }
[[ -f "$DTB" ]]    || { echo "ERROR: dtb not found: $DTB"; exit 1; }
if ! command -v zip >/dev/null 2>&1; then
    echo "ERROR: 'zip' is required. Install with: sudo apt install -y zip"
    exit 1
fi

mkdir -p "$OUT_DIR"
OUT_DIR="$(cd "$OUT_DIR" && pwd)"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

make_update_binary() {
    local dest="$1"
    cat > "$dest" << 'UPDATER'
#!/sbin/sh
# Recovery / adb sideload flasher for SM-T385 (gta2slte) Ubuntu kernel patch
OUTFD="/proc/self/fd/$2"
ZIPFILE="$3"

ui_print() {
    echo "ui_print $1" >> "$OUTFD"
    echo "ui_print" >> "$OUTFD"
}

ui_print "=========================================="
ui_print " SM-T385 (gta2slte) Ubuntu Kernel Patch"
ui_print "=========================================="

TMP="/tmp/gta2slte_patch"
rm -rf "$TMP"
mkdir -p "$TMP"

ui_print "- Extracting package..."
unzip -o "$ZIPFILE" -d "$TMP" >/dev/null 2>&1 || {
    ui_print "! ERROR: failed to extract zip"
    exit 1
}

if [ -f "$TMP/RELEASE_INFO.txt" ]; then
    while IFS= read -r line; do
        ui_print "  $line"
    done < "$TMP/RELEASE_INFO.txt"
fi

# 1) Flash boot.img to by-name/boot if included in this archive
if [ -f "$TMP/boot/boot.img" ] && [ -e /dev/block/by-name/boot ]; then
    ui_print "- Flashing boot.img to /dev/block/by-name/boot..."
    dd if="$TMP/boot/boot.img" of=/dev/block/by-name/boot bs=4M || {
        ui_print "! ERROR: failed to flash boot.img"
        exit 1
    }
    sync
fi

# 2) Update lk2nd extlinux boot files on internal cache partition (ext2)
CACHE_DEV="/dev/block/by-name/cache"
if [ -f "$TMP/boot/Image.gz" ] && [ -e "$CACHE_DEV" ]; then
    CACHE_MNT="/tmp/t385_cache"
    mkdir -p "$CACHE_MNT"
    if mount "$CACHE_DEV" "$CACHE_MNT" 2>/dev/null; then
        if [ -f "$CACHE_MNT/extlinux/extlinux.conf" ]; then
            ui_print "- Updating Image.gz & DTB on cache..."
            cp "$TMP/boot/Image.gz" "$CACHE_MNT/Image.gz"
            mkdir -p "$CACHE_MNT/dtbs/qcom"
            if [ -f "$TMP/boot/msm8917-samsung-gta2slte.dtb" ]; then
                cp "$TMP/boot/msm8917-samsung-gta2slte.dtb" "$CACHE_MNT/dtbs/qcom/"
            fi
            sync
        else
            ui_print "- cache has no extlinux.conf, skipping cache update."
        fi
        umount "$CACHE_MNT" 2>/dev/null || true
    fi
fi

# 3) If modules/ is included and ubuntu-root is present, copy modules
if [ -d "$TMP/modules" ] && [ -e /dev/disk/by-label/ubuntu-root ]; then
    ROOT_MNT="/tmp/t385_ubroot"
    mkdir -p "$ROOT_MNT"
    if mount /dev/disk/by-label/ubuntu-root "$ROOT_MNT" 2>/dev/null; then
        ui_print "- Installing kernel modules to ubuntu-root..."
        mkdir -p "$ROOT_MNT/lib/modules"
        cp -a "$TMP/modules/"* "$ROOT_MNT/lib/modules/"
        sync
        umount "$ROOT_MNT" 2>/dev/null || true
    fi
fi

rm -rf "$TMP"
ui_print "- Done! Reboot to apply changes."
exit 0
UPDATER
    chmod 755 "$dest"
}

build_variant() {
    local suffix="$1"
    local label="$2"
    local notes="$3"
    local include_extras="$4"

    local stage="$WORK/pkg_${label}"
    local zip_name="gta2slte-ubuntu-${VERSION}${suffix}.zip"
    local zip_path="$OUT_DIR/$zip_name"

    mkdir -p "$stage/META-INF/com/google/android" "$stage/boot"
    make_update_binary "$stage/META-INF/com/google/android/update-binary"
    echo "# dummy updater-script (handled by update-binary)" > "$stage/META-INF/com/google/android/updater-script"

    cp "$KERNEL" "$stage/boot/Image.gz"
    cp "$DTB" "$stage/boot/msm8917-samsung-gta2slte.dtb"

    if [[ -n "$BOOT_IMG" && -f "$BOOT_IMG" ]]; then
        cp "$BOOT_IMG" "$stage/boot/boot.img"
    fi

    if [[ "$include_extras" -eq 1 && -n "$MODULES_DIR" && -d "$MODULES_DIR" ]]; then
        mkdir -p "$stage/modules"
        cp -a "$MODULES_DIR" "$stage/modules/"
    fi

    if [[ -n "$HIFI_CONF" && -f "$HIFI_CONF" ]]; then
        mkdir -p "$stage/audio"
        cp "$HIFI_CONF" "$stage/audio/HiFi.conf"
    fi

    cat > "$stage/RELEASE_INFO.txt" << EOF
Version: ${VERSION}${suffix}
Variant: ${label}
Device:  Samsung Galaxy Tab A 8.0 (2017) LTE (SM-T385 / gta2slte)
Notes:   ${notes}
Built:   $(date -u +"%Y-%m-%d %H:%M UTC")
EOF

    rm -f "$zip_path"
    (cd "$stage" && zip -qr "$zip_path" .)
    echo "Created: $zip_path ($(du -h "$zip_path" | cut -f1))"
}

build_variant ""     "standard" "Full standard release with all stable fixes enabled." 1
build_variant ".bug" "bug"      "$BUG_NOTE" 0
build_variant ".1"   "extended" "$EXT_NOTE" 1

(cd "$OUT_DIR" && sha256sum "gta2slte-ubuntu-${VERSION}.zip" \
                            "gta2slte-ubuntu-${VERSION}.bug.zip" \
                            "gta2slte-ubuntu-${VERSION}.1.zip" > SHA256SUMS.txt)

echo "------------------------------------------------------------"
echo "Release packages ready in: $OUT_DIR"
cat "$OUT_DIR/SHA256SUMS.txt"
