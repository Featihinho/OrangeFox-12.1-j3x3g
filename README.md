<div align="center">
  <h1>OrangeFox Recovery 12.1</h1>
  <p><strong>Samsung Galaxy J3 (2016) — SM-J320H (<code>j3x3g</code>)</strong></p>

<p>
  <img src="https://img.shields.io/badge/OrangeFox-R12.0_(fox__12.1)-FF6F00?style=for-the-badge" alt="OrangeFox 12.1" />
  <img src="https://img.shields.io/badge/Android-12.1_Base-43A047?style=for-the-badge&logo=android&logoColor=white" alt="Android 12.1" />
  <img src="https://img.shields.io/badge/Kernel-Linux_3.10.65-43A047?style=for-the-badge&logo=linux&logoColor=white" alt="Linux 3.10.65" />
</p>
</div>

---

### Downloads

Download the latest release from **[GitHub Releases](https://github.com/ReQoRB/OrangeFox-12.1-j3x3g/releases/latest)**:
- `OrangeFox-R12.0-Unofficial-j3x3g.zip` — Flash via existing TWRP / OrangeFox *(includes Magisk & AromaFM)*
- `OrangeFox-R12.0-Unofficial-j3x3g.img.tar` — Flash via Odin (`AP` slot)
- `OrangeFox-R12.0-Unofficial-j3x3g.img` — DHTB-signed image

---

### Source Repositories (`fox_12.1`)

| Component | Repository |
| :--- | :--- |
| **Device Tree** | [ReQoRB/android_device_samsung_j3x3g](https://github.com/ReQoRB/android_device_samsung_j3x3g/tree/fox_12.1) |
| **Kernel Source (GPLv2)** | [ReQoRB/android_kernel_samsung_j3x3g](https://github.com/ReQoRB/android_kernel_samsung_j3x3g/tree/fox_12.1) |
| **Patches & Script** | [patches/](patches) • [apply-patches.sh](apply-patches.sh) |

---

### Installation

#### From Custom Recovery (Recommended)
1. Copy `OrangeFox-R12.0-Unofficial-j3x3g.zip` to your device.
2. Flash it in TWRP / OrangeFox — the device will reboot into OrangeFox Recovery automatically.

#### Via Odin (Windows)
1. Boot into **Download Mode** (`Volume Down + Home + Power`).
2. Load `OrangeFox-R12.0-Unofficial-j3x3g.img.tar` into the **`AP`** slot and uncheck **`Auto Reboot`**.
3. Click **Start**. After `PASS!`, hold `Volume Down + Power` until the screen turns black, then immediately hold `Volume Up + Home + Power`.

---

### Build Instructions

```bash
# 1. Initialize & sync OrangeFox 12.1
mkdir -p ~/fox_12.1 && cd ~/fox_12.1
repo init -u https://gitlab.com/OrangeFox/sync.git -b fox_12.1
repo sync -c -j$(nproc) --force-sync --no-clone-bundle --no-tags

# 2. Clone device & kernel sources
git clone -b fox_12.1 https://github.com/ReQoRB/android_device_samsung_j3x3g.git device/samsung/j3x3g
git clone -b fox_12.1 https://github.com/ReQoRB/android_kernel_samsung_j3x3g.git kernel/samsung/j3x3g

# 3. Apply patches
git clone https://github.com/ReQoRB/OrangeFox-12.1-j3x3g.git /tmp/OrangeFox-12.1-j3x3g
bash /tmp/OrangeFox-12.1-j3x3g/apply-patches.sh "$PWD"

# 4. Build
source build/envsetup.sh
source device/samsung/j3x3g/fox_j3x3g.sh
lunch twrp_j3x3g-eng
mka recoveryimage
```
