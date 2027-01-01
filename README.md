<div align="center"><img src="./.github/m3/hero-v4.svg" width="580" align="top" alt="OrangeFox R12.0" /><br /><img src="./.github/m3/sec-sources-v4.svg" width="580" align="top" alt="Source Repositories" /><br /><a href="https://github.com/Featihinho/android_device_samsung_j3x3g/tree/fox_12.1"><img src="./.github/m3/row-device-v4.svg" width="580" align="top" alt="Device Tree" /></a><br /><a href="https://github.com/Featihinho/android_kernel_samsung_j3x3g/tree/fox_12.1"><img src="./.github/m3/row-kernel-v4.svg" width="580" align="top" alt="Kernel Source" /></a><br /><a href="./patches/"><img src="./.github/m3/row-patches-v4.svg" width="580" align="top" alt="Source Patches" /></a><br /><a href="./apply-patches.sh"><img src="./.github/m3/row-script-v4.svg" width="580" align="top" alt="Patch Script" /></a></div>

<div align="center"><img src="./.github/m3/sec-build-v4.svg" width="580" align="top" alt="Build Instructions" /></div>
#### 1. Initialize & Sync OrangeFox 12.1
```bash
mkdir -p ~/fox_12.1 && cd ~/fox_12.1
repo init -u https://gitlab.com/OrangeFox/sync.git -b fox_12.1
repo sync -c -j$(nproc) --force-sync --no-clone-bundle --no-tags
```

#### 2. Clone Device & Kernel Sources
```bash
git clone -b fox_12.1 https://github.com/Featihinho/android_device_samsung_j3x3g.git device/samsung/j3x3g
git clone -b fox_12.1 https://github.com/Featihinho/android_kernel_samsung_j3x3g.git kernel/samsung/j3x3g
```

#### 3. Apply Required Source Patches
```bash
git clone https://github.com/Featihinho/OrangeFox-12.1-j3x3g.git /tmp/OrangeFox-12.1-j3x3g
bash /tmp/OrangeFox-12.1-j3x3g/apply-patches.sh "$PWD"
```

#### 4. Start the Build
```bash
source build/envsetup.sh
source device/samsung/j3x3g/fox_j3x3g.sh
lunch twrp_j3x3g-eng
mka recoveryimage
```
