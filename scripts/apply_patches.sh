#!/usr/bin/env bash
set -euo pipefail

# Apply all SM-T385 (gta2slte) mainline Linux 7.1.3 patches + DTS + config
# Usage: bash /path/to/ubuntu_patches_samsung_gta2slte/scripts/apply_patches.sh /path/to/linux

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LINUX_DIR="${1:-$PWD}"

if [[ ! -f "$LINUX_DIR/Makefile" ]] || [[ ! -d "$LINUX_DIR/arch/arm64/boot/dts/qcom" ]]; then
    echo "ERROR: '$LINUX_DIR' does not look like a Linux kernel source tree."
    echo "Usage: $0 /path/to/linux"
    exit 1
fi

echo "[1/3] Applying kernel patches (0001-0016)..."
for p in "$REPO_DIR"/kernel/000*.patch "$REPO_DIR"/kernel/001[0-6]*.patch; do
    [ -f "$p" ] || continue
    echo "  -> $(basename "$p")"
    patch -d "$LINUX_DIR" -p1 --forward --batch < "$p"
done

echo "[2/3] Applying DTS fix (0017-gta2slte-fix-tfa9890-sd-lines.patch)..."
DTS="$LINUX_DIR/arch/arm64/boot/dts/qcom/msm8917-samsung-gta2slte.dts"
if [[ -f "$DTS" ]]; then
    patch -d "$LINUX_DIR/arch/arm64/boot/dts/qcom" -p0 --forward --batch \
        < "$REPO_DIR/kernel/0017-gta2slte-fix-tfa9890-sd-lines.patch" || true
else
    echo "  -> NOTE: Copy msm8917-samsung-gta2slte.dts & gta2slte_wcnss_pronto.dtsi from ubuntu_kernel_samsung_msm8937 first."
fi

echo "[3/3] Done! Now build with:"
echo "  cd $LINUX_DIR"
echo "  ./scripts/config --disable DEBUG_INFO_BTF --disable DEBUG_INFO_BTF_MODULES --enable SECURITY_APPARMOR"
echo "  make ARCH=arm64 LLVM=1 olddefconfig"
echo "  make -j\$(nproc) ARCH=arm64 LLVM=1 Image.gz modules qcom/msm8917-samsung-gta2slte.dtb"
