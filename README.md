# openSUSE Tumbleweed Kernel & Driver Patch Releases — Samsung SM-T385 (`gta2slte`)

Welcome! This repository hosts **kernel & driver patch packages (`.zip`)** and documentation for **openSUSE Tumbleweed ARM64** on the **Samsung Galaxy Tab A 8.0 (2017) LTE (`SM-T385` / `gta2slte`, Qualcomm MSM8917)**.

*Tiếng Việt:* Chào mừng! Kho lưu trữ này cung cấp các **gói bản vá kernel, driver và hướng dẫn cài đặt** dành cho **openSUSE Tumbleweed ARM64** trên thiết bị **Samsung Galaxy Tab A 8.0 (2017) LTE (`SM-T385` / `gta2slte`, Qualcomm MSM8917)**.

Related openSUSE repositories (`tumbleweed-xfce` branch):
- Kernel & DTS: [`opensuse_kernel_samsung_msm8937`](https://github.com/Ducthinh2014123/opensuse_kernel_samsung_msm8937)
- Device configs & builder scripts: [`opensuse_device_samsung_gta2slte`](https://github.com/Ducthinh2014123/opensuse_device_samsung_gta2slte)
- Firmware extractor & switcher apps: [`opensuse_vendor_samsung_gta2slte`](https://github.com/Ducthinh2014123/opensuse_vendor_samsung_gta2slte)

> **Also Supported — LineageOS 24.0 (Android) for SM-T385 (`gta2slte`):**
> Looking to run Android alongside Linux? Check out our maintained **LineageOS 24.0** repositories:
> - **Device:** [`android_device_samsung_gta2slte`](https://github.com/Ducthinh2014123/android_device_samsung_gta2slte)
> - **Kernel:** [`android_kernel_samsung_msm8937_`](https://github.com/Ducthinh2014123/android_kernel_samsung_msm8937_)
> - **Patches & Releases:** [`android_patches_samsung_gta2slte`](https://github.com/Ducthinh2014123/android_patches_samsung_gta2slte)

---

## Default Login & SSH

| Image | Hostname | Username | Password | SSH (USB cable) |
|---|---|---|---|---|
| **openSUSE Tumbleweed XFCE** | `gta2slte-opensuse` | `opensuse` | `opensuse` | `ssh opensuse@10.15.19.82` |

> **Tip:** Change the default password after first login with `passwd`. `sudo` is enabled for `opensuse`.

### USB SSH Setup (`10.15.19.82`)
On your Linux PC, tell NetworkManager to leave the USB gadget interface unmanaged, assign `10.15.19.1/24`, and connect:

```bash
sudo nmcli device set enxbaadf00dcafe managed no
sudo ip link set enxbaadf00dcafe up
sudo ip addr replace 10.15.19.1/24 dev enxbaadf00dcafe
ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null opensuse@10.15.19.82
```

---

## Flashing to Internal eMMC (`lk2nd` Fastboot)

1. Build the rootfs tarball via GitHub Actions (`Build openSUSE Tumbleweed XFCE ARM64 Rootfs` in `opensuse_device_samsung_gta2slte`).
2. Pack the eMMC image (`dracut` + SM-T385 hardware fixes):
   ```bash
   unzip -o ~/Downloads/opensuse-tumbleweed-xfce-arm64-rootfs.zip -d ~/Downloads/
   sudo ./scripts/pack_opensuse_xfce_img.sh ~/Downloads/opensuse-tumbleweed-xfce-arm64-rootfs.tar.gz
   ```
3. Boot the tablet into `lk2nd` Fastboot mode (`Volume Down`) and flash `userdata`:
   ```bash
   fastboot flash userdata t385-opensuse-xfce-emmc.img
   fastboot reboot
   ```
4. Expand rootfs to full internal storage after first boot:
   ```bash
   sudo resize2fs /dev/disk/by-partlabel/userdata && df -h /
   ```

---

## Hardware Support Status (`7.1.3-msm89x7+`)
- **Display & GPU**: Adreno 306 (`FD306A`, `a300_pm4.fw` + `a300_pfp.fw`, `Accelerated: yes`)
- **Touchscreen & Auto-Rotate**: `stmfts` + `lis2hh12` (`t385-autorotate.py`, suspend masked to prevent touch loss)
- **Wi-Fi & Bluetooth**: `wcn36xx` (`WCNSS_*` + `apnhlos`/`modem` symlinks)
- **Audio**: `NXP TFA9890` loudspeaker via PipeWire + ALSA UCM2 (`samsung-gta2slt` symlink)
- **Charging**: `SM5703` hardware charging via TLMM GPIO 129 LOW (`1.0A`) + UPower notifications
- **Memory**: `zram-generator` (75% RAM, `zstd`)
