# openSUSE Tumbleweed & Debian/Ubuntu Kernel & Driver Patch Releases — Samsung SM-T385 (`gta2slte`)

Welcome! This repository hosts **lightweight kernel & driver patch packages (`.zip`)** distributed via **GitHub Releases** for **openSUSE Tumbleweed ARM64** on the **Samsung Galaxy Tab A 8.0 (2017) LTE (`SM-T385` / `gta2slte`, Qualcomm MSM8917)**.

*Tiếng Việt:* Chào mừng! Kho lưu trữ này cung cấp các **gói bản vá kernel và driver dung lượng nhỏ (`.zip`)**, được phân phối qua **GitHub Releases**, dành cho **openSUSE Tumbleweed ARM64** trên thiết bị **Samsung Galaxy Tab A 8.0 (2017) LTE (`SM-T385` / `gta2slte`, Qualcomm MSM8917)**.

Instead of re-downloading the full 6 GB microSD image every time a kernel fix or driver tweak lands, you can grab a small `.zip` from the **Releases** page and apply it directly.

*Tiếng Việt:* Thay vì phải tải lại toàn bộ file image 6 GB mỗi khi có bản sửa lỗi kernel hay driver mới, bạn chỉ cần tải một file `.zip` nhẹ trên mục **Releases** và áp dụng trực tiếp.

Related openSUSE repositories (`tumbleweed-xfce` Tumbleweed XFCE):
- Kernel & DTS: [`opensuse_kernel_samsung_msm8937`](https://github.com/Ducthinh2014123/opensuse_kernel_samsung_msm8937)
- Device configs & multi-boot scripts: [`opensuse_device_samsung_gta2slte`](https://github.com/Ducthinh2014123/opensuse_device_samsung_gta2slte)
- Firmware extractor & switcher apps: [`opensuse_vendor_samsung_gta2slte`](https://github.com/Ducthinh2014123/opensuse_vendor_samsung_gta2slte)

Related Debian repositories (`debian-13` Trixie XFCE, `debian-12-gnome` Bookworm GNOME 43, `debian-13-server` Trixie Server):
- Kernel & DTS: [`debian_kernel_samsung_msm8937`](https://github.com/Ducthinh2014123/debian_kernel_samsung_msm8937)
- Device configs & multi-boot scripts: [`debian_device_samsung_gta2slte`](https://github.com/Ducthinh2014123/debian_device_samsung_gta2slte)
- Firmware extractor & switcher apps: [`debian_vendor_samsung_gta2slte`](https://github.com/Ducthinh2014123/debian_vendor_samsung_gta2slte)

Related Ubuntu repositories (`ubuntu-24.04` XFCE, `ubuntu-24.04-gnome` GNOME, `ubuntu-24.04-kde` KDE Plasma, `ubuntu-24.04-kde-mobile` Plasma Mobile, `ubuntu-24.04-phosh` Phosh, `ubuntu-24.04-lxqt` LXQt, `ubuntu-24.04-server` Server):
- Kernel & DTS: [`ubuntu_kernel_samsung_msm8937`](https://github.com/Ducthinh2014123/ubuntu_kernel_samsung_msm8937) (`debian-12` / `ubuntu-24.04-kde-mobile` / `ubuntu-24.04-lxqt` / `ubuntu-24.04-phosh` / `ubuntu-24.04-kde` / `ubuntu-24.04-gnome` / `ubuntu-24.04` / `ubuntu-24.04-server`)
- Device configs & multi-boot scripts: [`ubuntu_device_samsung_gta2slte`](https://github.com/Ducthinh2014123/ubuntu_device_samsung_gta2slte) (`debian-12` / `ubuntu-24.04-kde-mobile` / `ubuntu-24.04-lxqt` / `ubuntu-24.04-phosh` / `ubuntu-24.04-kde` / `ubuntu-24.04-gnome` / `ubuntu-24.04` / `ubuntu-24.04-server`)
- Firmware extractor & switcher apps: [`ubuntu_vendor_samsung_gta2slte`](https://github.com/Ducthinh2014123/ubuntu_vendor_samsung_gta2slte) (`debian-12` / `ubuntu-24.04-kde-mobile` / `ubuntu-24.04-lxqt` / `ubuntu-24.04-phosh` / `ubuntu-24.04-kde` / `ubuntu-24.04-gnome` / `ubuntu-24.04` / `ubuntu-24.04-server`)

> **Also Supported — LineageOS 24.0 (Android) for SM-T385 (`gta2slte`):**
> Looking to run Android standalone or alongside Ubuntu (Dual-Boot / Triple-Boot)? Check out our maintained **LineageOS 24.0** repositories:
> - **Device:** [`android_device_samsung_gta2slte`](https://github.com/Ducthinh2014123/android_device_samsung_gta2slte)
> - **Kernel:** [`android_kernel_samsung_msm8937_`](https://github.com/Ducthinh2014123/android_kernel_samsung_msm8937_)
> - **Patches & Releases:** [`android_patches_samsung_gta2slte`](https://github.com/Ducthinh2014123/android_patches_samsung_gta2slte)
> - **Vendor:** [`proprietary_vendor_samsung_gta2slte`](https://github.com/Ducthinh2014123/proprietary_vendor_samsung_gta2slte)
>
> **Need Root?** Download a release tag ending in **`.1`** (e.g., `beta.1.1`, `beta.2.1`) for pre-built root support — recommended if you plan to use **`VaoUbuntu.apk`** / **`VaoUbuntuServer.apk`** for 1-tap switching between Android and Ubuntu.
>
> **Hỗ trợ thêm — LineageOS 24.0 (Android) cho SM-T385 (`gta2slte`):** Bạn cũng có thể cài **LineageOS 24.0** để dùng riêng hoặc chạy song song **Dual-Boot / Triple-Boot** cùng Ubuntu. Nếu cần quyền **Root** để dùng app chuyển nhanh 1 chạm **`VaoUbuntu.apk`** / **`VaoUbuntuServer.apk`**, hãy tải bản release có đuôi **`.1`** (ví dụ: `beta.1.1`, `beta.2.1`).

---

## Release Tag Conventions

Each release cycle is published in up to **three** variants (example using `v0.1.0-beta.1`):

| Tag | Variant | Purpose |
|---|---|---|
| `vX.Y.Z-beta.N` | **Full (Standard)** | Recommended release with all currently stable fixes enabled (display, touch, GPU, Wi-Fi/BT, loudspeaker, sensors, etc.). |
| `vX.Y.Z-beta.N.bug` | **Reduced / Debug** | Test or workaround build with one or more problematic features temporarily disabled. Disabled features and reasons are always listed in the release notes. |
| `vX.Y.Z-beta.N.1` | **Extended** | Optional build containing extra modules, experimental tweaks, or advanced options on top of the standard `beta.N` release. |

Verify downloads against the included `SHA256SUMS.txt` before flashing.

*Tiếng Việt:* Hãy kiểm tra file tải về với `SHA256SUMS.txt` đi kèm trước khi flash (`.N` = bản đầy đủ, `.N.bug` = bản rút gọn/debug, `.N.1` = bản mở rộng / kèm tính năng nâng cao).

---

## Installation Guide

> **Warning:** Back up your important data before modifying partitions. All flashing is at your own risk.
> *Tiếng Việt:* **Cảnh báo:** Hãy sao lưu dữ liệu quan trọng trước khi chia hoặc sửa phân vùng. Mọi thao tác flash đều do bạn tự chịu trách nhiệm.
>
> **Important (`lk2nd` quirk):** On `SM-T385`, `lk2nd-gta2slte.img` scans **internal eMMC**, not the microSD slot. Keep `Image.gz`, `initrd.img`, `dtbs/qcom/msm8917-samsung-gta2slte.dtb`, and lowercase `extlinux/extlinux.conf` on internal **`cache`** (`mmcblk0p46`, `ext2`, 300 MB) in every setup below.
> *Tiếng Việt:* **Lưu ý quan trọng (`lk2nd`):** Trên `SM-T385`, `lk2nd-gta2slte.img` chỉ quét **bộ nhớ trong eMMC**, không quét khe thẻ nhớ. Vì vậy hãy đặt `Image.gz`, `initrd.img`, `dtbs/qcom/msm8917-samsung-gta2slte.dtb` và `extlinux/extlinux.conf` (viết thường) lên phân vùng **`cache`** (`mmcblk0p46`, `ext2`, 300 MB) trong mọi cách cài bên dưới.

### Prerequisites (All Setups)

Flash **`lk2nd`** to **`recovery`** in Download Mode (`Volume Down + Home + Power`) so **LineageOS 24.0** (`boot` / `mmcblk0p23`) remains untouched:

```bash
heimdall flash --RECOVERY lk2nd-gta2slte.img
```

### Default Login (XFCE, GNOME, KDE, Phosh & Server)

| Image | Hostname | Username | Password | SSH (USB cable) |
|---|---|---|---|---|
| **Ubuntu 24.04 Desktop (XFCE)** | `gta2slte-ubuntu` | `ubuntu` | `ubuntu` | `ssh ubuntu@10.15.19.82` |
| **Ubuntu 24.04 GNOME (Minimal)** | `gta2slte-gnome` | `ubuntu` | `ubuntu` | `ssh ubuntu@10.15.19.82` |
| **Ubuntu 24.04 KDE Mobile (Plasma Mobile)** | `gta2slte-kde-mobile` | `ubuntu` | `ubuntu` | `ssh ubuntu@10.15.19.82` |
| **Ubuntu 24.04 Phosh (Tablet)** | `gta2slte-phosh` | `ubuntu` | `ubuntu` | `ssh ubuntu@10.15.19.82` |
| **Ubuntu 24.04 LXQt (Lightweight)** | `gta2slte-lxqt` | `ubuntu` | `ubuntu` | `ssh ubuntu@10.15.19.82` |
| **Ubuntu 24.04 Server** | `gta2slte-server` | `ubuntu` | `ubuntu` | `ssh ubuntu@10.15.19.82` |
| **Debian 13 (Trixie) XFCE** | `gta2slte-debian` | `debian` | `debian` | `ssh debian@10.15.19.82` |
| **Debian 12 (Bookworm) GNOME 43** | `gta2slte-debian-gnome` | `debian` | `debian` | `ssh debian@10.15.19.82` |
| **Debian 13 (Trixie) Server** | `gta2slte-debian-server` | `debian` | `debian` | `ssh debian@10.15.19.82` |
| **openSUSE Tumbleweed XFCE** | `gta2slte-opensuse` | `opensuse` | `opensuse` | `ssh opensuse@10.15.19.82` |

> **Tip:** Change the default password after first login with `passwd` (especially on Server before exposing it on your network). Both Desktop and Server have `sudo` enabled for `ubuntu`.
> *Tiếng Việt:* **Mẹo:** Đổi mật khẩu mặc định ngay sau lần đăng nhập đầu bằng lệnh `passwd` (đặc biệt trên bản Server). Cả Desktop và Server đều đã cấp sẵn quyền `sudo` cho user `ubuntu`.

### USB SSH Setup *(When Wi-Fi Is Not Configured Yet)*

Both **Desktop** and **Server** expose a USB network gadget at **`10.15.19.82`**. Assign **`10.15.19.1/24`** to your PC's USB network interface first:

*Tiếng Việt:* Cả **Desktop** và **Server** đều mở sẵn mạng USB tại IP **`10.15.19.82`**. Hãy gán IP tĩnh **`10.15.19.1/24`** cho cổng mạng USB trên máy tính trước khi SSH:

- **Linux PC:**
  ```bash
  # Check the interface name if it differs from enxbaadf00dcafe:
  ip -br link

  sudo nmcli device set enxbaadf00dcafe managed no 2>/dev/null || true
  sudo ip addr replace 10.15.19.1/24 dev enxbaadf00dcafe
  sudo ip link set enxbaadf00dcafe up
  ssh ubuntu@10.15.19.82
  ```

- **Windows PC *(PowerShell as Administrator)*:**
  ```powershell
  # Find the USB Ethernet / RNDIS / NCM adapter name:
  Get-NetAdapter

  # Replace "Ethernet 2" with your USB adapter's Name:
  New-NetIPAddress -InterfaceAlias "Ethernet 2" -IPAddress 10.15.19.1 -PrefixLength 24
  ssh ubuntu@10.15.19.82
  ```

### Fixing `REMOTE HOST IDENTIFICATION HAS CHANGED` *(Desktop ↔ Server)*

Because **Desktop** (`gta2slte-ubuntu`) and **Server** (`gta2slte-server`) have different SSH host keys while sharing the same IP (USB **`10.15.19.82`** or router-assigned Wi-Fi IP like **`192.168.1.119`**), switching between them triggers a host key warning. Connect cleanly with:

*Tiếng Việt:* Do **Desktop** (`gta2slte-ubuntu`) và **Server** (`gta2slte-server`) có SSH host key khác nhau nhưng dùng chung IP (USB **`10.15.19.82`** hoặc Wi-Fi **`192.168.1.119`**), khi chuyển qua lại sẽ báo lỗi đổi key. Dùng lệnh dưới đây để SSH bình thường:

```bash
ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no ubuntu@10.15.19.82
# or over Wi-Fi (replace with your tablet's IP):
ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no ubuntu@192.168.1.119
```

*(Or permanently remove the old key with `ssh-keygen -R 192.168.1.119` — works on both Linux and Windows.)*

---

## 0. Single-Boot (One-Boot) on Internal eMMC *(Replaces Android)*

Best if you want maximum storage speed and full `userdata` (~10.9 GB) for Ubuntu with **no Android** on the device.

*Tiếng Việt:* **Cài 1 hệ điều hành (Single-Boot) trên bộ nhớ trong eMMC (Thay thế Android):** Phù hợp nếu bạn muốn tốc độ eMMC tối đa và dùng trọn `userdata` (~10.9 GB) cho Ubuntu, **không giữ Android**.

1. **Enter Download Mode** (`Volume Down + Home + Power`) and flash **`lk2nd`** to **`boot`**:
   *Tiếng Việt:* Vào Download Mode (`Giảm âm lượng + Home + Nguồn`) và flash `lk2nd` vào phân vùng `boot`:
   ```bash
   heimdall flash --BOOT lk2nd-gta2slte.img
   ```
2. **Enter `lk2nd` Fastboot mode** (hold `Volume Down` or `Volume Up` during boot) and flash either the **Desktop** or **Server** `ext4` rootfs image to **`userdata`**:
   *Tiếng Việt:* Vào Fastboot của `lk2nd` (giữ `Giảm` hoặc `Tăng âm lượng` khi khởi động) và flash ảnh rootfs **Desktop** hoặc **Server** vào `userdata`:
   ```bash
   fastboot flash userdata ubuntu-t385-desktop-rootfs.img
   # or, for headless Server:
   fastboot flash userdata ubuntu-t385-server-rootfs.img
   ```
3. **Install boot files onto internal `cache` (`ext2`, 300 MB)** and write `extlinux/extlinux.conf`:
   *Tiếng Việt:* Chép file boot lên phân vùng `cache` (`ext2`, 300 MB) và tạo file `extlinux/extlinux.conf`:
   ```text
   timeout 1
   default ubuntu
   label ubuntu
       linux /Image.gz
       initrd /initrd.img
       devicetree /dtbs/qcom/msm8917-samsung-gta2slte.dtb
       append clk_ignore_unused pd_ignore_unused rw root=PARTLABEL=userdata rootwait console=tty0
   ```
4. **Update `/etc/fstab`** inside the rootfs to mount `PARTLABEL=userdata` on `/`, then **reboot** — the tablet now boots straight into Ubuntu on every power-on, no microSD card required.
   *Tiếng Việt:* Cập nhật `/etc/fstab` trong rootfs để mount `PARTLABEL=userdata` vào `/`, sau đó **khởi động lại** — máy sẽ vào thẳng Ubuntu mỗi lần bật nguồn, không cần thẻ nhớ.

---

## 1. Dual-Boot: Android + Ubuntu 24.04 Desktop

### 1A. On Internal eMMC *(Faster storage)*

Best if you want faster eMMC speed and can dedicate a partition (or shrink `userdata`, ~10.9 GB total) to Ubuntu Desktop.

*Tiếng Việt:* **Dual-Boot Android + Desktop trên bộ nhớ trong eMMC:** Tốt nếu muốn tốc độ eMMC nhanh hơn và có thể thu nhỏ `userdata` (~10.9 GB) để tạo phân vùng riêng (`ubuntu-root`) cho Ubuntu Desktop.

1. **Prepare an `ext4` rootfs partition on eMMC** (either shrink Android `userdata` and create a new partition labeled `ubuntu-root`, or use `userdata` directly if you do **not** need Android user data — single-boot).
2. **Flash the Desktop rootfs** (`ubuntu-t385-desktop-rootfs.img`) to the target partition:
   ```bash
   fastboot flash <TARGET_PARTITION> ubuntu-t385-desktop-rootfs.img
   ```
   *(If replacing Android entirely, flash `lk2nd-gta2slte.img` to `boot` instead of `recovery` and flash rootfs to `userdata`.)*
3. **Install boot files onto internal `cache` (`ext2`, 300 MB)** and write `extlinux/extlinux.conf`:
   ```text
   timeout 1
   default ubuntu
   label ubuntu
       linux /Image.gz
       initrd /initrd.img
       devicetree /dtbs/qcom/msm8917-samsung-gta2slte.dtb
       append clk_ignore_unused pd_ignore_unused rw root=PARTLABEL=<TARGET_PARTITION> rootwait console=tty0
   ```
4. **Update `/etc/fstab`** inside the Ubuntu rootfs to match `PARTLABEL=<TARGET_PARTITION>` (or `LABEL=ubuntu-root`).
5. **Switch OSes:** use `VaoUbuntu.apk` (Android → Desktop) and `sudo to-android` (Desktop → Android).
   *Tiếng Việt:* Chuyển hệ điều hành: bấm app **`VaoUbuntu.apk`** (Android → Desktop) và chạy **`sudo to-android`** (Desktop → Android).

### 1B. On microSD Card *(Recommended — keeps Android untouched)*

16 GB+ microSD card recommended (A1/U1 or faster).

*Tiếng Việt:* **Dual-Boot Android + Desktop trên thẻ nhớ (Khuyên dùng — giữ nguyên Android):** Nên dùng thẻ nhớ microSD từ 16 GB trở lên (chuẩn A1/U1 hoặc nhanh hơn).

1. **Build or download** `ubuntu-t385-sdcard.img` (`scripts/build_ubuntu_sdcard.sh` from [`ubuntu_device_samsung_gta2slte`](https://github.com/Ducthinh2014123/ubuntu_device_samsung_gta2slte)).
2. **Write the image to your microSD card** *(verify `/dev/sdX` with `lsblk` first!)*:
   ```bash
   sudo umount /dev/sdX1 /dev/sdX2 2>/dev/null || true
   sudo dd if=ubuntu-t385-sdcard.img of=/dev/sdX bs=4M status=progress conv=fsync
   ```
3. **Expand `sdX2` (`ubuntu-root`) to fill the card:**
   ```bash
   sudo parted /dev/sdX resizepart 2 100%
   sudo e2fsck -f /dev/sdX2
   sudo resize2fs /dev/sdX2
   ```
4. **Install boot files onto internal `cache` (`ext2`, 300 MB):**
   - Boot Ubuntu once via `fastboot boot ubuntu-boot.img` from `lk2nd`.
   - Format `/dev/disk/by-partlabel/cache` as `ext2` and copy `Image.gz`, `initrd.img`, `dtbs/qcom/msm8917-samsung-gta2slte.dtb`, and `extlinux/extlinux.conf` with `root=UUID=<ROOT_UUID>` (or `root=LABEL=ubuntu-root`).
5. **Switch OSes:** use `VaoUbuntu.apk` (`param[0]=0x02`) and `sudo to-android` (`param[0]=0x01`).

---

## 2. Dual-Boot: Android + Ubuntu 24.04 Server

Lightweight headless server (`gta2slte-server`): **~179 MB RAM idle**, **~569 MB disk**, `openssh-server`, `avahi-daemon`, `wcn36xx` Wi-Fi, and USB SSH (`10.15.19.82`). Default login: `ubuntu` / `ubuntu`.

*Tiếng Việt:* **Dual-Boot Android + Ubuntu 24.04 Server:** Bản server tối giản không giao diện (`gta2slte-server`): ăn **~179 MB RAM**, ổ đĩa **~569 MB**, có sẵn `openssh-server`, `avahi-daemon`, Wi-Fi `wcn36xx`, và USB SSH (`10.15.19.82`). Tài khoản mặc định: `ubuntu` / `ubuntu`.

### 2A. On Internal eMMC *(Faster storage, tiny footprint)*

1. **Create an `ext4` partition** on internal eMMC labeled `server-root` (e.g., 2–4 GB shrunk from `userdata`, or use `userdata` directly for single-boot Server).
2. **Copy `rootfs-server/`** (built by `scripts/build_ubuntu_server_sdcard.sh`) onto the partition, or flash the ext4 image via `fastboot flash <TARGET_PARTITION> ubuntu-server-rootfs.img`.
3. **Update `/etc/fstab`** inside the Server rootfs:
   ```text
   LABEL=server-root / ext4 defaults,noatime 0 1
   ```
4. **Install boot files onto internal `cache` (`ext2`, 300 MB)** and write `extlinux/extlinux.conf`:
   ```text
   timeout 1
   default ubuntu-server
   label ubuntu-server
       linux /Image.gz
       initrd /initrd.img
       devicetree /dtbs/qcom/msm8917-samsung-gta2slte.dtb
       append clk_ignore_unused pd_ignore_unused rw root=LABEL=server-root rootwait console=tty0
   ```
5. **Switch OSes:** use `VaoUbuntuServer.apk` (Android → Server) and `sudo to-android` (Server → Android).

### 2B. On microSD Card *(Recommended — keeps Android untouched)*

Any 4 GB+ microSD card is plenty.

1. **Build** `ubuntu-t385-server-sdcard.img` using `scripts/build_ubuntu_server_sdcard.sh` from [`ubuntu_device_samsung_gta2slte`](https://github.com/Ducthinh2014123/ubuntu_device_samsung_gta2slte) (`ubuntu-24.04-server` branch).
2. **Write the image to your microSD card** *(verify `/dev/sdX` carefully with `lsblk`!)*:
   ```bash
   sudo umount /dev/sdX1 /dev/sdX2 2>/dev/null || true
   sudo dd if=ubuntu-t385-server-sdcard.img of=/dev/sdX bs=4M status=progress conv=fsync
   ```
3. **Expand `sdX2` (`server-root`) if desired:**
   ```bash
   sudo parted /dev/sdX resizepart 2 100%
   sudo e2fsck -f /dev/sdX2
   sudo resize2fs /dev/sdX2
   ```
4. **Install boot files onto internal `cache` (`ext2`, 300 MB)** with `root=LABEL=server-root` in `extlinux/extlinux.conf` (same snippet as **2A**).
5. **First login & Wi-Fi:**
   ```bash
   # On PC (USB cable):
   sudo nmcli device set enxbaadf00dcafe managed no 2>/dev/null || true
   sudo ip addr replace 10.15.19.1/24 dev enxbaadf00dcafe
   sudo ip link set enxbaadf00dcafe up
   ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no ubuntu@10.15.19.82

   # Inside Server:
   sudo nmcli --ask device wifi connect "YOUR_WIFI_SSID"
   ```

### 2C. Dual-Boot: Ubuntu 24.04 Desktop + Ubuntu 24.04 Server *(No Android)*

Run **both** Ubuntu Desktop and Ubuntu Server without Android (flash `lk2nd-gta2slte.img` to `boot` instead of `recovery` if using eMMC only).

*Tiếng Việt:* **Dual-Boot Desktop + Server (Không cần Android):** Chạy song song cả Ubuntu Desktop và Ubuntu Server (nếu chỉ dùng bộ nhớ trong eMMC thì flash `lk2nd-gta2slte.img` vào `boot` thay vì `recovery`).

- **On Internal eMMC:** split `userdata` (~10.9 GB) into `LABEL=ubuntu-root` (~7–8 GB, Desktop) and `LABEL=server-root` (~2–3 GB, Server).
- **On microSD Card:** use the same `p1` (`ubuntu-boot`) / `p2` (`ubuntu-root`) / `p3` (`server-root`) layout as **Triple-Boot 3B** (see **Partitioning Guide** below for 32 / 64 / 128 / 256 GB cards).
- Put both `extlinux.conf.desktop` (`root=LABEL=ubuntu-root`) and `extlinux.conf.server` (`root=LABEL=server-root`) on internal `cache/extlinux/`.
- **Switch OSes:** `sudo to-server` (Desktop → Server) and `sudo to-desktop` (Server → Desktop).

---

## 3. Triple-Boot: Android + Ubuntu 24.04 Desktop + Ubuntu 24.04 Server

### 3A. On Internal eMMC *(Advanced — repartitioning required)*

> **Caution:** Repartitioning internal eMMC (`mmcblk0`) carries a risk of bricking if done carelessly. Back up `EFS`, `modemst1`, `modemst2`, `persist`, and `param` first.
> *Tiếng Việt:* **Cảnh báo:** Chia lại phân vùng bộ nhớ trong eMMC (`mmcblk0`) có rủi ro gây lỗi máy nếu làm sai. Hãy sao lưu `EFS`, `modemst1`, `modemst2`, `persist` và `param` trước khi thao tác.

1. Keep **LineageOS 24.0** on `boot` (`mmcblk0p23`) and **`lk2nd`** on `recovery` (`mmcblk0p24`).
2. Split your available eMMC space (e.g., from `userdata`, ~10.9 GB) into two `ext4` partitions:
   - `LABEL=ubuntu-root` (~7–8 GB) — **Ubuntu 24.04 Desktop**
   - `LABEL=server-root` (~2–3 GB) — **Ubuntu 24.04 Server**
3. Copy/flash Desktop rootfs to `ubuntu-root` and Server rootfs to `server-root`, updating each `/etc/fstab` to use its `LABEL=`.
4. Put **both** config files on internal **`cache/extlinux/`**:
   - `extlinux.conf.desktop` (`root=LABEL=ubuntu-root`)
   - `extlinux.conf.server` (`root=LABEL=server-root`)
5. Install the switcher scripts (`to-server`, `to-desktop`, `to-android`) and Android APKs (`VaoUbuntu.apk`, `VaoUbuntuServer.apk`) — see **Switching Between OSes** below.

### 3B. On a Single microSD Card *(Tested & Recommended)*

Tested on a 32 GB microSD card (`~29.1 GiB`):

| Partition | Label | Size | OS / Role |
|---|---|---|---|
| `p1` | `ubuntu-boot` | ~256 MB | Shared boot backup (`ext2`) |
| `p2` | `ubuntu-root` | ~20 GB | **Ubuntu 24.04 Desktop** (`ext4`) |
| `p3` | `server-root` | ~8.4 GB | **Ubuntu 24.04 Server** (`ext4`, ~569 MB used) |
| eMMC `mmcblk0p23` | `boot` | — | **LineageOS 24.0** |
| eMMC `mmcblk0p24` | `recovery` | — | **`lk2nd-gta2slte.img`** |
| eMMC `mmcblk0p46` | `cache` | 300 MB | `Image.gz`, `initrd.img`, `dtb`, `extlinux.conf{.desktop,.server}` |

1. **Start from a working Ubuntu Desktop microSD card** (Setup **1B**), plug it into your PC as `/dev/sdX`, shrink `p2`, and create `p3` (`server-root`):
   ```bash
   sudo e2fsck -f /dev/sdX2 && sudo resize2fs /dev/sdX2 20G
   sudo parted /dev/sdX resizepart 2 20.5GiB
   sudo parted /dev/sdX mkpart primary ext4 20.5GiB 100%
   sudo mkfs.ext4 -F -L server-root /dev/sdX3
   ```
2. **Copy `rootfs-server/` into `/dev/sdX3`** and update `/etc/fstab` to use `LABEL=`:
   ```bash
   sudo mkdir -p /tmp/mnt_srv
   sudo mount /dev/sdX3 /tmp/mnt_srv
   sudo rsync -aHAX --numeric-ids /path/to/rootfs-server/ /tmp/mnt_srv/
   sudo tee /tmp/mnt_srv/etc/fstab >/dev/null <<'EOF'
   LABEL=server-root / ext4 defaults,noatime 0 1
   LABEL=ubuntu-boot /boot ext2 defaults,nofail 0 2
   EOF
   ```
   Copy `to-desktop` and `to-android` into `/tmp/mnt_srv/usr/local/bin/`, then `sync && sudo umount /tmp/mnt_srv`.
3. **Create both boot configs on internal `cache/extlinux/`:**
   - `extlinux.conf.desktop` — your existing working Desktop config
   - `extlinux.conf.server` — same kernel/initrd/dtb, with `root=LABEL=server-root`

---

## 4. Quad-Boot: Android + Ubuntu XFCE + Ubuntu GNOME + Ubuntu Server

> **Now Supported — Quad-Boot on SM-T385 (`gta2slte`)!**
> You can now run **4 operating systems** side-by-side on a single 64 GB+ microSD card (keeping internal eMMC for **LineageOS 24.0**): **Android (LineageOS 24.0) + Ubuntu 24.04 XFCE + Ubuntu 24.04 GNOME (Minimal + LightDM + zram) + Ubuntu 24.04 Server**.
>
> *Tiếng Việt:* **Đã hỗ trợ Quad-Boot trên SM-T385 (`gta2slte`)!** Giờ đây bạn có thể chạy song song cả **4 hệ điều hành** trên 1 thẻ nhớ 64 GB+ (eMMC giữ nguyên cho **LineageOS 24.0**): **Android (LineageOS 24.0) + Ubuntu 24.04 XFCE + Ubuntu 24.04 GNOME (tối giản + LightDM + zram) + Ubuntu 24.04 Server**.

| Partition | Label | 64 GB Recommended | 128 GB Recommended | OS / Role |
|---|---|---|---|---|
| `p1` | `ubuntu-boot` | 256 MB | 256 MB | Shared boot backup (`ext2`) |
| `p2` | `ubuntu-root` | **24 GB** | **50 GB** | **Ubuntu 24.04 XFCE** (`ext4`) |
| `p3` | `gnome-root` | **24 GB** | **48 GB** | **Ubuntu 24.04 GNOME** (`ext4`, `~1.4 GB` fresh) |
| `p4` | `server-root` | **~10.5 GB** | **~20.5 GB** | **Ubuntu 24.04 Server** (`ext4`, `~569 MB` fresh) |
| eMMC `mmcblk0p23` | `boot` | — | — | **LineageOS 24.0** |
| eMMC `mmcblk0p24` | `recovery` | — | — | **`lk2nd-gta2slte.img`** |
| eMMC `mmcblk0p46` | `cache` | 300 MB | 300 MB | `Image.gz`, `initrd.img`, `dtb`, `extlinux.conf{.desktop,.gnome,.server}` |

- Put `extlinux.conf.desktop`, `extlinux.conf.gnome` (`root=LABEL=gnome-root`), and `extlinux.conf.server` (`root=LABEL=server-root`) on internal **`cache/extlinux/`**.
- Switch anytime from Ubuntu using **`sudo to-desktop`**, **`sudo to-gnome`**, **`sudo to-server`**, or **`sudo to-android`** (POSIX `'\002'` / `'\001'`).
- *Tiếng Việt:* Chép đủ 3 file `extlinux.conf.desktop`, `extlinux.conf.gnome`, `extlinux.conf.server` vào `cache/extlinux/` — chuyển qua lại mọi lúc bằng **`sudo to-desktop`**, **`sudo to-gnome`**, **`sudo to-server`**, và **`sudo to-android`**.

---

## Partitioning Guide (Recommended & Custom)

You can size your partitions however you like — the tables below are **recommended defaults** based on actual usage (`Ubuntu Desktop` ~4.9 GB fresh, `Ubuntu Server` ~570 MB fresh). **Single-Boot** skips partitioning (it uses the full `userdata` ~10.9 GB on eMMC).

*Tiếng Việt:* **Hướng dẫn chia ổ (Gợi ý & Tùy chỉnh):** Bạn có thể chia dung lượng tùy ý — các bảng dưới đây là mức **khuyên dùng (recommend)** dựa trên dung lượng thực tế (`Ubuntu Desktop` ~4.9 GB, `Ubuntu Server` ~570 MB). **Single-Boot** bỏ qua bước chia ổ vì dùng trọn `userdata` (~10.9 GB).

### A. Internal eMMC Partitioning *(16 GB total on SM-T385, `~10.9 GB` usable `userdata`)*

> **Caution:** Back up `EFS`, `modemst1`, `modemst2`, `persist`, and `param` before modifying the eMMC partition table. Use `microSD` if you want zero risk to internal storage.

| Setup | Recommended Split (out of `~10.9 GB` `userdata`) | Notes |
|---|---|---|
| **Dual-Boot: Android + Desktop** | Android `userdata`: **~4 GB** · `ubuntu-root`: **~6.9 GB** | Tight for heavy apps — prefer `microSD` if you install a lot |
| **Dual-Boot: Android + Server** | Android `userdata`: **~8 GB** · `server-root`: **~2.9 GB** | Comfortable for both Android and lightweight Server |
| **Triple-Boot: Android + Desktop + Server** | Android `userdata`: **~3 GB** · `ubuntu-root`: **~6 GB** · `server-root`: **~1.9 GB** | Very tight; only recommended if you have no microSD card |

**Custom eMMC split example** *(run from recovery/live shell on `/dev/mmcblk0`, replace `<USERDATA_PART>`, `<NEW_START>`, `<NEW_END>` with values from `parted /dev/mmcblk0 unit MiB print`)*:

```bash
# 1. Inspect current partition layout (NEVER guess start/end offsets!)
sudo parted /dev/mmcblk0 unit MiB print

# 2. Shrink userdata filesystem and partition (example: leave space at the end)
sudo e2fsck -f /dev/mmcblk0p<USERDATA_PART>
sudo resize2fs /dev/mmcblk0p<USERDATA_PART> <ANDROID_SIZE>G
sudo parted /dev/mmcblk0 resizepart <USERDATA_PART> <USERDATA_END>MiB

# 3. Create new Ubuntu partition(s) with custom sizes:
# Dual-Boot (Desktop OR Server):
sudo parted /dev/mmcblk0 mkpart ubuntu-root ext4 <USERDATA_END>MiB 100%
sudo mkfs.ext4 -F -L ubuntu-root /dev/mmcblk0p<NEW_PART>     # or -L server-root

# Triple-Boot (split remaining space between Desktop and Server):
sudo parted /dev/mmcblk0 mkpart ubuntu-root ext4 <USERDATA_END>MiB <DESKTOP_END>MiB
sudo parted /dev/mmcblk0 mkpart server-root ext4 <DESKTOP_END>MiB 100%
sudo mkfs.ext4 -F -L ubuntu-root /dev/mmcblk0p<DESKTOP_PART>
sudo mkfs.ext4 -F -L server-root /dev/mmcblk0p<SERVER_PART>
```

### B. microSD Card Partitioning *(Internal eMMC stays 100% for Android)*

#### Dual-Boot on microSD *(Desktop OR Server)*

Use the whole card for your chosen OS (just expand `p2` to `100%`):

| Card Size | `p1` (`ubuntu-boot`) | `p2` (`ubuntu-root` or `server-root`) |
|---|---|---|
| **32 GB** (`~29.1 GiB`) | 256 MB | ~28.8 GiB |
| **64 GB** (`~59 GiB`) | 256 MB | ~58.7 GiB |
| **128 GB** (`~119 GiB`) | 256 MB | ~118.7 GiB |
| **256 GB** (`~238 GiB`) | 256 MB | ~237.7 GiB |

```bash
# Expand p2 to fill the card (or replace 100% with e.g. 40GiB to leave free space)
sudo parted /dev/sdX resizepart 2 100%
sudo e2fsck -f /dev/sdX2
sudo resize2fs /dev/sdX2
```

#### Triple-Boot on a Single microSD Card *(eMMC stays 100% for Android)*

| Card Size | `p1` (`ubuntu-boot`) | `p2` (`ubuntu-root`, Desktop) | `p3` (`server-root`, Server) |
|---|---|---|---|
| **32 GB** (`~29.1 GiB`) *(tested)* | 256 MB | **20 GB** (`resizepart 2 20.5GiB`) | **~8.6 GB** (rest) |
| **64 GB** (`~59 GiB`) | 256 MB | **40 GB** (`resizepart 2 40.5GiB`) | **~18.5 GB** (rest) |
| **128 GB** (`~119 GiB`) | 256 MB | **80 GB** (`resizepart 2 80.5GiB`) | **~38.5 GB** (rest) |
| **256 GB** (`~238 GiB`) | 256 MB | **160 GB** (`resizepart 2 160.5GiB`) | **~77.5 GB** (rest) |

**Custom microSD Triple-Boot command** *(pick any size you want for `<DESKTOP_SIZE>` and `<DESKTOP_END>`, leaving ~0.5 GiB gap above the filesystem size before `resizepart`)*:

```bash
# Replace /dev/sdX carefully after checking lsblk!
# Example: 64 GB card with 40 GB Desktop + rest for Server:
#   DESKTOP_FS=40G   DESKTOP_END=40.5GiB
# Example: 128 GB card with 80 GB Desktop + rest for Server:
#   DESKTOP_FS=80G   DESKTOP_END=80.5GiB
# Example: 256 GB card with 160 GB Desktop + rest for Server:
#   DESKTOP_FS=160G  DESKTOP_END=160.5GiB

sudo e2fsck -f /dev/sdX2
sudo resize2fs /dev/sdX2 <DESKTOP_FS>
sudo parted /dev/sdX resizepart 2 <DESKTOP_END>
sudo parted /dev/sdX mkpart primary ext4 <DESKTOP_END> 100%
sudo mkfs.ext4 -F -L server-root /dev/sdX3
```

---

## Switching Between OSes

> **Important (`dash` quirk):** On Ubuntu 24.04, `/bin/sh` is `dash`, where `printf '\x02'` writes literal `\` (`0x5c`) instead of byte `0x02` (causing `aboot` to fall back to Android). Always use POSIX octal **`'\002'`** (Ubuntu) and **`'\001'`** (Android).
> *Tiếng Việt:* **Lưu ý quan trọng (`dash`):** Trên Ubuntu 24.04, `/bin/sh` dùng `dash` nên `printf '\x02'` sẽ ghi ký tự `\` (`0x5c`) thay vì byte `0x02` (khiến máy tự quay về Android). Luôn dùng chuẩn POSIX **`'\002'`** (Ubuntu) và **`'\001'`** (Android).

### Quick Cheat Sheet (by Setup)

| Setup | Switching Commands / APKs |
|---|---|
| **Dual-Boot (Android + Desktop)** | Desktop → Android: **`sudo to-android`** · Android → Desktop: tap **`Vào Ubuntu`** APK *(Android does not use `sudo`)* |
| **Dual-Boot (Android + Server)** | Server → Android: **`sudo to-android`** · Android → Server: tap **`Vào Ubuntu Server`** APK *(Android does not use `sudo`)* |
| **Dual-Boot (Desktop + Server, no Android)** | Desktop → Server: **`sudo to-server`** · Server → Desktop: **`sudo to-desktop`** |
| **Triple-Boot (Android + Desktop + Server)** | From Ubuntu: **`sudo to-desktop`**, **`sudo to-server`**, **`sudo to-android`** · From Android: tap **`Vào Ubuntu`** or **`Vào Ubuntu Server`** APK |

### Install Switcher Scripts (One-Line Copy-Paste)

**1. `/usr/local/bin/to-android`** *(install on Ubuntu Desktop and/or Server)*:
```bash
sudo tee /usr/local/bin/to-android >/dev/null <<'EOF'
#!/bin/sh
printf '\001' | dd of=/dev/disk/by-partlabel/param bs=1 count=1 conv=notrunc
dd if=/dev/zero of=/dev/disk/by-partlabel/fota bs=1 count=64 conv=notrunc 2>/dev/null || true
sync
reboot
EOF
sudo chmod 755 /usr/local/bin/to-android
```

**2. `/usr/local/bin/to-desktop`** *(install on Ubuntu Server)*:
```bash
sudo tee /usr/local/bin/to-desktop >/dev/null <<'EOF'
#!/bin/sh
set -e
mkdir -p /tmp/t385-cache
mount /dev/disk/by-partlabel/cache /tmp/t385-cache
cp /tmp/t385-cache/extlinux/extlinux.conf.desktop /tmp/t385-cache/extlinux/extlinux.conf
printf '\002' | dd of=/dev/disk/by-partlabel/param bs=1 count=1 conv=notrunc
sync
umount /tmp/t385-cache
reboot
EOF
sudo chmod 755 /usr/local/bin/to-desktop
```

**3. `/usr/local/bin/to-server`** *(install on Ubuntu Desktop)*:
```bash
sudo tee /usr/local/bin/to-server >/dev/null <<'EOF'
#!/bin/sh
set -e
mkdir -p /tmp/t385-cache
mount /dev/disk/by-partlabel/cache /tmp/t385-cache
cp /tmp/t385-cache/extlinux/extlinux.conf.server /tmp/t385-cache/extlinux/extlinux.conf
printf '\002' | dd of=/dev/disk/by-partlabel/param bs=1 count=1 conv=notrunc
sync
umount /tmp/t385-cache
reboot
EOF
sudo chmod 755 /usr/local/bin/to-server
```

**4. Android APKs** *(install via `adb install -r` and grant Root in KernelSU/Magisk)*:
- **`VaoUbuntu.apk`** (**Vào Ubuntu**) — copies `extlinux.conf.desktop` → `extlinux.conf`, sets `param[0]=0x02`, reboots to **Desktop**.
- **`VaoUbuntuServer.apk`** (**Vào Ubuntu Server**) — copies `extlinux.conf.server` → `extlinux.conf`, sets `param[0]=0x02`, reboots to **Server**.

- **1-click Desktop shortcuts without password prompt:**
  ```bash
  echo 'ubuntu ALL=(ALL) NOPASSWD: /usr/local/bin/to-server, /usr/local/bin/to-desktop, /usr/local/bin/to-android' | sudo tee /etc/sudoers.d/t385-boot
  sudo chmod 440 /etc/sudoers.d/t385-boot
  ```
  And keep `Terminal=false` in `~/Desktop/vao-ubuntu-server.desktop`.

*(Note: When switching between Desktop and Server over the shared USB IP `10.15.19.82`, SSH with `-o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no` to avoid host key conflict warnings.)*

---

## How to Flash Patch Releases (`.zip`)

> **Note:** Always back up your current working `boot` / `dtb` before flashing a new patch release.
> *Tiếng Việt:* **Lưu ý:** Luôn sao lưu `boot` / `dtb` đang chạy ổn định trước khi flash bản vá `.zip` mới.

### Option A — Recovery / `adb sideload` (TWRP / OrangeFox)
1. Download the desired `.zip` from **Releases**.
2. Reboot into custom recovery (`TWRP` / `OrangeFox`).
3. On your tablet, tap **Advanced → ADB Sideload** and swipe to start.
4. On your computer, run:
   ```bash
   adb sideload gta2slte-ubuntu-v0.1.0-beta.1.zip
   ```
   *(Or copy the `.zip` to storage and flash it via **Install**.)*
5. Reboot back into Ubuntu.

### Option B — Direct Update on Ubuntu (`lk2nd` + `cache` dual-boot)
If `lk2nd` is installed on `recovery` and boots Ubuntu via `/extlinux/extlinux.conf` on the internal `cache` partition:
1. Extract `boot/Image.gz` and `boot/msm8917-samsung-gta2slte.dtb` from the `.zip`.
2. Mount `cache` and copy them in place:
   ```bash
   sudo mkdir -p /mnt/lk2nd_boot
   sudo mount /dev/disk/by-partlabel/cache /mnt/lk2nd_boot
   sudo cp Image.gz /mnt/lk2nd_boot/Image.gz
   sudo cp msm8917-samsung-gta2slte.dtb /mnt/lk2nd_boot/dtbs/qcom/msm8917-samsung-gta2slte.dtb
   sudo sync && sudo umount /mnt/lk2nd_boot
   ```
3. If the archive also includes `modules/`, extract them into `/lib/modules/` and reboot.

---

## Feature Status (Ubuntu 24.04 ARM64 / Linux `7.1.3-msm89x7+`)

| Feature | Status | Notes |
|---|---|---|
| Boot (`lk2nd` → `extlinux`) | ✅ Working | Dual-boot with LineageOS 24.0 via 1-byte `param[0]` switch (`0x01` Android / `0x02` Ubuntu) |
| Display (`BOE TV080WXM`) | ✅ Working | 800×1280 @ 60 Hz |
| Touchscreen (`stmfts`) | ✅ Working | Reliable with `t385-touch-kick.service` |
| GPU (`Adreno 306` / `freedreno`) | ✅ Working | OpenGL 3.1 / GLES 3.0 / Mesa 25.2.8 (`FD306A`) |
| Bottom Loudspeaker (`TFA9890`) | ✅ Working | Fixed with `qcom,sd-lines = <0>;` (`0017` patch), no `Tfa9890.cnt` required |
| Earpiece (`EAR_S` / `PRI_MI2S_RX`) | ✅ Working | Clean playback via ALSA/PipeWire |
| Wi-Fi (`wcn36xx` 2.4 / 5 GHz) | ✅ Working | Requires device-specific NV calibration extracted from your own tablet |
| Bluetooth (`bluez` / `blueman`) | ✅ Working | Tested with HID keyboards and A2DP audio |
| Auto-rotate (`lis2hh12`) | ✅ Working | Synced with `xrandr`, `xinput`, and `onboard` |
| Battery & Charging (`sm5703`) | ✅ Working | Pull **`nCHGEN` (TLMM GPIO 129)** LOW (`gpioset --mode=signal gpiochip0 129=0`) + `udevadm trigger` for `UPower` (`STATUS3=0x03`, real charging & ⚡ icon on GNOME/XFCE/Server) |
| LTE Modem (`wwan0` / `bam-dmux`) | 🟡 WIP | `wwan0` interface enumerates; full QMI/ModemManager data setup untested |
| Cameras (`s5k5e3` / `s5k4h5`) | 🟡 WIP | V4L2 camera subsystem nodes appear; `libcamera` tuning WIP |
| Video Decode (`venus`) | 🟡 WIP | Firmware symlinked; hardware decode testing pending |
| USB-C OTG Host (`sm5703`) | ✅ Working | Works with `dr_mode = "host"` DTB + `SM5703 OperationMode = 7` (`0x57` 5V VBUS boost via `otg-on`) |

---

## Packaging Release `.zip` Files

To build all three release variants (`.N`, `.N.bug`, `.N.1`) plus `SHA256SUMS.txt` from a kernel build directory:

*Tiếng Việt:* **Đóng gói bản phát hành `.zip`:** Để tạo đủ 3 gói release (`.N`, `.N.bug`, `.N.1`) kèm `SHA256SUMS.txt` từ thư mục build kernel:

```bash
./scripts/build_release_zips.sh \
  --version v0.1.0-beta.1 \
  --kernel /path/to/out/boot/Image.gz \
  --dtb /path/to/out/boot/msm8917-samsung-gta2slte.dtb \
  --out ./dist
```

Optional flags:
- `--boot-img /path/to/boot.img` — include an Android `boot.img` (flashed to `by-name/boot` in Recovery mode)
- `--modules /path/to/lib/modules/<kver>` — bundle kernel modules
- `--hifi /path/to/HiFi.conf` — bundle PipeWire/ALSA UCM config
- `--bug-note "Disabled feature X for testing"` — embedded in the `.bug` package's `RELEASE_INFO.txt`
- `--ext-note "Extra modules/tweaks included"` — embedded in the `.1` package's `RELEASE_INFO.txt`

---

## Repository Structure

- `kernel/` — mainline Linux `7.1.3-msm89x7+` patch series (`0001`–`0017`, incl. `0017-gta2slte-fix-tfa9890-sd-lines.patch`)
- `lk2nd/` — `lk2nd` patches (`0001`–`0002`)
- `userspace/` — Ubuntu 24.04 userspace fixes (`onboard` Python 3.12 patch notes)
- `scripts/apply_patches.sh` — applies all kernel patches (`0001`–`0017`) to a `linux` (`v7.1.3-r1`) source tree in one command
- `scripts/build_release_zips.sh` — automated packager for `.N`, `.N.bug`, and `.N.1` flashable `.zip` releases

### Applying Patches

```bash
git clone --depth 1 --branch v7.1.3-r1 https://github.com/msm89x7-mainline/linux
bash scripts/apply_patches.sh ./linux
```

---

## Support & EOL Notice

This is a community, hobbyist port provided **as-is** with no warranty. Please check the **Releases** and **Issues** tabs for current maintenance status.

*Tiếng Việt:* **Thông báo hỗ trợ & EOL:** Đây là bản port cộng đồng được chia sẻ **nguyên trạng (as-is)** và không đi kèm bảo hành. Vui lòng theo dõi mục **Releases** và **Issues** để cập nhật trạng thái hỗ trợ mới nhất.

- **Status / Trạng thái:** Actively maintained (experimental / beta) — Đang tiếp tục phát triển & bảo trì
- **EOL:** Not planned — any end-of-life announcement will be posted here in advance. *(Chưa có kế hoạch ngừng hỗ trợ; nếu có sẽ thông báo trước tại đây.)*
