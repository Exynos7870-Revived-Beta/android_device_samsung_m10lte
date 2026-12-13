#
# Copyright (C) 2019 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

DEVICE_PATH := device/samsung/m10lte

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += device/samsung/m10lte

# audio type guard
TARGET_DEVICE_HAS_M10LTE_AUDIO_HAL := true
TARGET_DEVICE_HAS_A6LTE_AUDIO_HAL := false
TARGET_DEVICE_HAS_OSS_AUDIO_HAL := false
TARGET_DEVICE_HAS_OSS_AUDIO_HAL_WITH_TFA_AMP := true

ifeq ($(TARGET_DEVICE_HAS_M10LTE_AUDIO_HAL),true)
TARGET_DEVICE_HAS_TFA_AMP := true
TARGET_DEVICE_HAS_PREBUILT_AUDIO_HAL := true
endif

ifeq ($(TARGET_DEVICE_HAS_OSS_AUDIO_HAL_WITH_TFA_AMP),true)
TARGET_DEVICE_HAS_TFA_AMP := true
endif

# Launch Android API level
PRODUCT_SHIPPING_API_LEVEL := 27

# Permissions
PRODUCT_COPY_FILES += \

ifeq ($(TARGET_DEVICE_HAS_M10LTE_AUDIO_HAL),true)
# Custom mixer_paths prebuilt
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/audio/prebuilt/mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths.xml \
    $(DEVICE_PATH)/configs/audio/prebuilt/mixer_gains.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_gains.xml
endif

# Bootanimation
TARGET_SCREEN_HEIGHT := 1520
TARGET_SCREEN_WIDTH := 720

# Graphics
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xhdpi
PRODUCT_AAPT_PREBUILT_DPI := xhdpi hdpi

# Bluetooth
PRODUCT_PACKAGES += \
    android.hardware.bluetooth.audio@2.0-impl \
    audio.bluetooth.default

# Fingerprint
PRODUCT_PACKAGES += \

# NFC
PRODUCT_PACKAGES += \

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    $(DEVICE_PATH)/overlay

# Ramdisk
PRODUCT_PACKAGES += \
    mobicore.rc \
    init.wifi_device.rc

# Shims
PRODUCT_PACKAGES += \

# Wifi
PRODUCT_PACKAGES += \
    android.hardware.wifi@1.0-service \
    hostapd \
    libwifi-hal \
    libwpa_client \
    wificond \
    wifiloader \
    wifilogd \
    wlutil \
    wpa_supplicant \
    wpa_supplicant.conf

PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/wifi/p2p_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/p2p_supplicant_overlay.conf \
    $(DEVICE_PATH)/configs/wifi/wpa_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wpa_supplicant_overlay.conf

# Properties
-include $(DEVICE_PATH)/vendor_prop.mk

# Inherit from common
$(call inherit-product, device/samsung/universal7870-common/device-common.mk)

$(call inherit-product-if-exists, vendor/samsung/m10lte/m10lte-vendor.mk)
