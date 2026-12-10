#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
# Privacy variant. Both products share one device tree (config.fs, sepolicy, rro_overlays,
# system.prop), so a fix in either one benefits both; this file overrides only product-level
# differences such as the package list and properties.
#
# OEM component exclusion list: intentionally empty; extend via PRODUCT_PACKAGES filter-out.

# FROGGERPRO_ADB_LEVER=1 -> ro.adb.secure=0 (adb without on-screen tap) for unbootable builds.
# Must precede the inherit: common.mk reads WITH_ADB_INSECURE at product-parse time only.
ifeq ($(FROGGERPRO_ADB_LEVER),1)
WITH_ADB_INSECURE := true
endif

$(call inherit-product, device/nothing/FroggerPro/lineage_FroggerPro.mk)

# PRODUCT_NAME must differ from lineage_FroggerPro, or out/ and the OTA collide.
PRODUCT_NAME := lineage_FroggerPro_privacy

# Privacy settings app, with the switches that actually take effect plus the level selector.
# It lives in the device tree rather than in hardware/nothing so that no upstream repo is forked.
PRODUCT_PACKAGES += \
    FroggerProPrivacy

# Marks which variant a device is running. Intentionally has no code reader -- it is a
# human-facing getprop marker (ro.froggerpro.variant).
PRODUCT_PROPERTY_OVERRIDES += \
    ro.froggerpro.variant=privacy

PRODUCT_MODEL := A069P
PRODUCT_BRAND := Nothing
PRODUCT_DEVICE := FroggerPro
PRODUCT_MANUFACTURER := Nothing

# Filtering vendor properties here does not work: persist.sys.usb.config comes from system.prop via config.mk into both products. A per-variant adb-off default needs a system.prop split.

# Privacy baseline, build-time only and not runtime-switchable.
