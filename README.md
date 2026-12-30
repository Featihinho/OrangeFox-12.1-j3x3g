<div align="center">
  <p align="center">
    <img src="https://orangefox.download/favicon.svg" alt="OrangeFox" width="192" />
  </p>
  <h1>OrangeFox Recovery 12.1</h1>
  <p><strong>Samsung Galaxy J3 (2016) — SM-J320H (<code>j3x3g</code>)</strong></p>

  <p>
    <img src="https://img.shields.io/badge/Kernel-Linux_3.10.65-FF6F00?style=for-the-badge&logo=linux&logoColor=white" alt="Linux 3.10.65" />
    <a href="https://github.com/ReQoRB/OrangeFox-12.1-j3x3g/releases/latest">
      <img src="https://img.shields.io/badge/Download-GitHub_Releases-43A047?style=for-the-badge&logo=github&logoColor=white" alt="Releases" />
    </a>
  </p>
</div>

---

### Installation

- **From TWRP / OrangeFox (Recommended):** Flash `OrangeFox-R12.0-Unofficial-j3x3g.zip` — the device will reboot into OrangeFox automatically.
- **Via Odin (Windows):** Flash `OrangeFox-R12.0-Unofficial-j3x3g.img.tar` in the `AP` slot with `Auto Reboot` unchecked, boot directly into recovery (`Vol Down + Power`, then `Vol Up + Home + Power`), and flash `OrangeFox-R12.0-Unofficial-j3x3g.zip` once inside OrangeFox to enable Fox Addons (`Magisk` & `AromaFM`).

---

### Source Repositories (`fox_12.1`)

| Component | Repository |
| :--- | :--- |
| **Device Tree** | [ReQoRB/android_device_samsung_j3x3g](https://github.com/ReQoRB/android_device_samsung_j3x3g/tree/fox_12.1) |
| **Kernel Source** | [ReQoRB/android_kernel_samsung_j3x3g](https://github.com/ReQoRB/android_kernel_samsung_j3x3g/tree/fox_12.1) |
| **Patches & Script** | [patches/](patches) • [apply-patches.sh](apply-patches.sh) |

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
