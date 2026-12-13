# TWRP for the Samsung Galaxy J6

TWRP device tree for Samsung Galaxy J6 (`m10lte`), based on the TWRP AOSP 12.1 manifest.

## Build
```bash
source build/envsetup.sh
lunch twrp_m10lte-eng
mka recoveryimage
```
The recovery image is `out/target/product/m10lte/recovery.img`.
