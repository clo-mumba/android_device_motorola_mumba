#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# AAPT
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# API Level
BOARD_SHIPPING_API_LEVEL := 202404
PRODUCT_SHIPPING_API_LEVEL := 36

# Boot animation
TARGET_SCREEN_HEIGHT := 2400
TARGET_SCREEN_WIDTH := 1080

# Camera
$(call soong_config_set,libcameraservice,ext_lib,//$(LOCAL_PATH):libcameraservice_extension.mumba)

# Dex-pre-opt exclusions
$(call add-product-dex-preopt-module-config,MotoSignatureApp,disable)

# Display
TARGET_SCREEN_DENSITY := 390

# Init
PRODUCT_PACKAGES += \
    init.mmi.overlay.rc \
    init.mumba.parts.rc \
    init.vendor.st21nfc.rc \
    init.oem.fingerprint2.sh

# Kernel
KERNEL_PREBUILT_DIR := device/motorola/mumba-kernel
TARGET_KERNEL_VERSION := 6.6
TARGET_USES_KERNEL_PLATFORM := false

# Overlays
PRODUCT_PACKAGES += \
    FrameworksResDevice \
    SettingsResDevice \
    SystemUIResDevice

# NFC
TARGET_USES_ST_NFC := true

DEVICE_NON_NFC_SKUS := b d

PRODUCT_COPY_FILES += \
$(foreach sku, $(DEVICE_NON_NFC_SKUS), \
    $(LOCAL_PATH)/configs/permissions/unavail.android.hardware.nfc.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/sku_$(sku)/unavail.android.hardware.nfc.xml)

# Parts
PRODUCT_PACKAGES += \
    MumbaGameMode \
    MumbaParts

# Perf
TARGET_PROVIDES_QTI_PERF_BLOBS := true
TARGET_PERF_VARIANT := parrotlite

# QTI Common Components
TARGET_COMMON_QTI_COMPONENTS := \
    audio \
    av \
    bt \
    charging \
    overlay \
    perf \
    usb \
    vibrator \
    wfd \
    wlan

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# VINTF
ODM_MANIFEST_SKUS += b d dn dne n ne
ODM_MANIFEST_B_FILES := \
    $(LOCAL_PATH)/configs/vintf/sku/manifest_b.xml \
    device/motorola/sm6450-common/configs/vintf/manifest_parrot_ss.xml
ODM_MANIFEST_D_FILES := $(LOCAL_PATH)/configs/vintf/sku/manifest_d.xml
ODM_MANIFEST_DN_FILES := $(LOCAL_PATH)/configs/vintf/sku/manifest_dn.xml
ODM_MANIFEST_DNE_FILES := $(LOCAL_PATH)/configs/vintf/sku/manifest_dne.xml
ODM_MANIFEST_N_FILES := \
    $(LOCAL_PATH)/configs/vintf/sku/manifest_n.xml \
    device/motorola/sm6450-common/configs/vintf/manifest_parrot_ss.xml
ODM_MANIFEST_NE_FILES := \
    $(LOCAL_PATH)/configs/vintf/sku/manifest_ne.xml \
    device/motorola/sm6450-common/configs/vintf/manifest_parrot_ss.xml

# Inherit from motorola sm6450-common
$(call inherit-product, device/motorola/sm6450-common/common.mk)

# Vendor
$(call inherit-product, vendor/motorola/mumba/mumba-vendor.mk)

# Dolby
$(call inherit-product, hardware/dolby/dolby.mk)

# MotCamera
$(call inherit-product, vendor/motorola/mumba-motcamera/mumba-motcamera-vendor.mk)

# Wi-Fi
TARGET_WIFI_VARIANTS := adrastea
