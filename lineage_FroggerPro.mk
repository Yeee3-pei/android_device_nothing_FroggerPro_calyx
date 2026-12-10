#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Must come AFTER every inherit: vendor/lineage/config/common.mk overwrites earlier assignments while parsing.
# Left EMPTY on purpose — add_json_bool treats any non-empty string as true, so ":= false" keeps the restriction.

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic_system.mk)

$(call inherit-product, $(SRC_TARGET_DIR)/product/handheld_product.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/telephony_product.mk)

$(call inherit-product, $(SRC_TARGET_DIR)/product/handheld_system_ext.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/telephony_system_ext.mk)

$(call inherit-product, $(SRC_TARGET_DIR)/product/handheld_vendor.mk)

$(call inherit-product, device/nothing/FroggerPro/device.mk)
# Tree shared between LineageOS and CalyxOS checkouts; inherit whichever vendor common exists — make skips a missing inherit silently, so a fixed path would drop the userspace without error.
ifeq ($(wildcard vendor/calyx/config/common_phone.mk),)
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)
else
$(call inherit-product, vendor/calyx/config/common_phone.mk)
endif

# microG signature spoofing is upstream but gated on ro.debuggable, which vendor/lineage ties to WITH_ADB_INSECURE; clearing the var restores the AOSP userdebug default (adb auth untouched).
# Must be empty (not := false) and placed after the common_full_phone.mk inherit; cost is the userdebug SELinux/tooling relaxations.
PRODUCT_NOT_DEBUGGABLE_IN_USERDEBUG :=

PRODUCT_BRAND := Nothing
PRODUCT_DEVICE := FroggerPro
PRODUCT_MANUFACTURER := Nothing
PRODUCT_MODEL := A069P
PRODUCT_NAME := lineage_FroggerPro

PRODUCT_GMS_CLIENTID_BASE := android-nothing

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="qssi_64-user 16 BQ2A.250913.001-BP2A.250605.031.A3 2609071153 release-keys" \
    BuildFingerprint=Nothing/FroggerPro/FroggerPro:16/BQ2A.250913.001-BP2A.250605.031.A3/2609071153:user/release-keys \
    DeviceName=FroggerPro \
    DeviceProduct=FroggerPro \
    SystemDevice=FroggerPro \
    SystemName=FroggerPro

# The privacy app belongs to the privacy variant only (lineage_FroggerPro_privacy.mk), so this
# product stays a plain LineageOS build.