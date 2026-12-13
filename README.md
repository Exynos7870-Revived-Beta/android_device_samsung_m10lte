# OrangeFox for the Samsung Galaxy M10

OrangeFox device tree for Samsung Galaxy M10 (`m10lte`, Exynos 7870), based on Android 12.1.

## Build
```bash
source build/envsetup.sh
lunch twrp_m10lte-eng
mka recoveryimage
```
The recovery image is `out/target/product/m10lte/recovery.img`.
