<div align="center">
  <h1>OrangeFox Recovery 12.1 (R12.0)</h1>
  <p><strong>Samsung Galaxy J3 (2016) — SM-J320H (<code>j3x3g</code>)</strong></p>

<p>
  <img src="https://img.shields.io/badge/OrangeFox-R12.0_(fox__12.1)-FF6F00?style=for-the-badge" alt="OrangeFox R12.0" />
  <img src="https://img.shields.io/badge/Base-Android_12.1-43A047?style=for-the-badge&logo=android&logoColor=white" alt="Android 12.1" />
  <img src="https://img.shields.io/badge/Kernel-Linux_3.10.65-43A047?style=for-the-badge&logo=linux&logoColor=white" alt="Linux 3.10.65" />
  <img src="https://img.shields.io/badge/Size-15.95_MiB_/_16_MiB-1976D2?style=for-the-badge" alt="15.95 MiB" />
</p>
</div>

---

### Downloads

Get the latest verified builds from the **[GitHub Releases](https://github.com/ReQoRB/OrangeFox-12.1-j3x3g/releases/latest)** page:
- `OrangeFox-R12.0-Unofficial-j3x3g.img.tar` — Flash directly via **Odin** (`AP` slot)
- `OrangeFox-R12.0-Unofficial-j3x3g.img` — DHTB-signed image for flashing from TWRP/OrangeFox/Heimdall
- `OrangeFox-R12.0-Unofficial-j3x3g.zip` — Full signed OrangeFox installer (includes **Magisk v31.1** & **AromaFM**)

---

### Features & Hardware Status

| Subsystem | Status | Notes |
| :--- | :--- | :--- |
| **Samsung DHTB Boot** | Working | Signed `15.95 MiB` image (`<= 16 MiB` partition limit) |
| **Display & True Colors** | Working | 720×1280 Super AMOLED, true `RGBX_8888`, uniform 16:9 scaling, 50% default brightness, 120s timeout |
| **Touchscreen (`ist30xxc`)** | Working | Full tap, drag, scroll & slider support; `accelerometer_sensor` blacklisted |
| **Hardware Keys** | Working | Power, Volume Up/Down, Home (`KEY_HOMEPAGE` wakes blanked screen), Back & Recents; on-screen navbar disabled |
| **Rear Flashlight (SM5701)** | Working | Boost + FLED enabled, tuned to cool 70 mA torch current |
| **ADB, MTP & Sideload** | Working | ~25 MB/s `adb push`, ~19 MB/s `adb pull`, zero-error MTP (`04e8:6860`), full `minadbd` Sideload |
| **Partitions & Storage** | Working | `/system`, `/data`, `/cache`, `/efs`, `/productinfo`, `/preload`, `/boot`, `/recovery`, MicroSD & USB-OTG |
| **Filesystems** | Working | `ext2/3/4`, `vfat`, in-kernel `exfat`, full read/write/format **NTFS** (`ntfs-3g` / `mkfs.ntfs` / `fsck.ntfs`) |
| **OrangeFox Extras** | Working | All 14 fonts (`GoogleSans`, `FiraCode`, etc.), **App Manager (`aapt`)**, `nano`, **MagiskBoot v31.1**, **AromaFM**, `openaes` encrypted backups, 28 languages |
| **Sensors & Misc** | Working | Battery %, CPU temperature, vibration, TRT timezone, true-color screenshots, native `reboot recovery` & `Download Mode` |
| **Disk Encryption (FDE/FBE)** | Not Supported | Normal screen lock (PIN/pattern/password) on unencrypted custom ROMs like crDroid 10 works with **zero issues**; encrypted `/data` requires Format Data |

---

### Source Repositories (`fox_12.1`)

| Component | Repository | Description |
| :--- | :--- | :--- |
| **Device Tree** | [ReQoRB/android_device_samsung_j3x3g](https://github.com/ReQoRB/android_device_samsung_j3x3g/tree/fox_12.1) | OrangeFox 12.1 device tree for `SM-J320H` (`j3x3g`) |
| **Kernel Source (GPLv2)** | [ReQoRB/android_kernel_samsung_j3x3g](https://github.com/ReQoRB/android_kernel_samsung_j3x3g/tree/fox_12.1) | Linux 3.10.65 recovery kernel source (`j3x3g-fox-safe_defconfig`) |
| **Patches & Scripts** | [patches/](patches) • [assets/](assets) • [apply-patches.sh](apply-patches.sh) | 5 required Linux 3.10.65 / Android 12.1 compatibility patches |

---

### Installation Instructions

#### Method 1 — From Existing TWRP / OrangeFox (Recommended)
1. Download `OrangeFox-R12.0-Unofficial-j3x3g.zip` to your device or MicroSD card.
2. Boot into your current custom recovery.
3. Flash `OrangeFox-R12.0-Unofficial-j3x3g.zip` — the device will automatically reboot into OrangeFox Recovery 12.1.

#### Method 2 — Via Odin (Windows)
1. Download `OrangeFox-R12.0-Unofficial-j3x3g.img.tar`.
2. Boot the phone into **Download Mode** (`Volume Down + Home + Power`).
3. Open Odin, load the `.tar` file into the **`AP`** slot, and **uncheck `Auto Reboot`**.
4. Click **Start** and wait for `PASS!`.
5. Hold `Volume Down + Power` until the screen turns black, then immediately hold `Volume Up + Home + Power` to boot straight into OrangeFox Recovery.
6. *(Optional)* Flash `OrangeFox-R12.0-Unofficial-j3x3g.zip` once inside OrangeFox to install AromaFM & Magisk add-on files to `/sdcard/Fox`.

---

### Build Instructions

#### 1. Initialize OrangeFox `fox_12.1` Source
```bash
mkdir -p ~/fox_12.1 && cd ~/fox_12.1
repo init -u https://gitlab.com/OrangeFox/sync.git -b fox_12.1
repo sync -c -j$(nproc) --force-sync --no-clone-bundle --no-tags
```

#### 2. Clone Device & Kernel Sources
```bash
git clone -b fox_12.1 https://github.com/ReQoRB/android_device_samsung_j3x3g.git device/samsung/j3x3g
git clone -b fox_12.1 https://github.com/ReQoRB/android_kernel_samsung_j3x3g.git kernel/samsung/j3x3g
```

#### 3. Apply Compatibility Patches
```bash
git clone https://github.com/ReQoRB/OrangeFox-12.1-j3x3g.git /tmp/OrangeFox-12.1-j3x3g
bash /tmp/OrangeFox-12.1-j3x3g/apply-patches.sh "$PWD"
```

#### 4. Start the Build
```bash
source build/envsetup.sh
source device/samsung/j3x3g/fox_j3x3g.sh
lunch twrp_j3x3g-eng
mka recoveryimage
```
