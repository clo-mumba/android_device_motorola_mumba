#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)

# Inherit from mumba device
$(call inherit-product, device/motorola/mumba/device.mk)

# Platform (required before aospa-target.mk inherits device/qcom/common/common.mk)
TARGET_BOARD_PLATFORM := parrot

# GPS
$(call inherit-product, device/qcom/common/system/gps/qti-gps.mk)

PRODUCT_SOONG_NAMESPACES += \
    device/qcom/common/vendor/gps

PRODUCT_PACKAGES += \
    QCOMGPSFrameworksOverlay

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.location.gps.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.location.gps.xml

# Power-off alarm
$(call inherit-product, vendor/qcom/common/system/alarm/alarm-vendor.mk)

# Blur
TARGET_USES_BLUR := true

# Inherit from the AOSPA configuration.
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

# Boot animation
TARGET_BOOT_ANIMATION_RES := 1080

PRODUCT_NAME := aospa_mumba
PRODUCT_DEVICE := mumba
PRODUCT_MANUFACTURER := motorola
PRODUCT_BRAND := motorola
PRODUCT_MODEL := motorola moto g57 power

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="mumba_g-user 17 A171WAAM-A171-ST2.1 933d2 release-keys" \
    BuildFingerprint=motorola/mumba_g/mumba:17/A171WAAM-A171-ST2.1/933d2:user/release-keys \
    DeviceName=mumba \
    DeviceProduct=mumba_g \
    SystemDevice=mumba \
    SystemName=mumba_g

PRODUCT_GMS_CLIENTID_BASE := android-motorola
