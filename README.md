# PitchBlack Recovery Project (PBRP) for the Samsung Galaxy M10

PitchBlack Recovery Project (PBRP) device tree for Samsung Galaxy M10 (`m10lte`, Exynos 7870), based on Android 12.1.

## Build
```bash
source build/envsetup.sh
lunch pb_m10lte-eng
mka pbrp
```
The recovery image is `out/target/product/m10lte/recovery.img`.
