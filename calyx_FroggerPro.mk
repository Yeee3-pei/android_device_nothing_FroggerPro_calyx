#
# SPDX-FileCopyrightText: The Calyx Institute
# SPDX-License-Identifier: Apache-2.0
#

# Device config is shared with lineage_FroggerPro.mk; this file only adds CalyxOS product identity.
# TARGET_DISABLE_EPPE set as Calyx's own products do; otherwise calyx config/common.mk requires a Calendar module this tree lacks.
TARGET_DISABLE_EPPE := true

$(call inherit-product, device/nothing/FroggerPro/lineage_FroggerPro.mk)

# keys.mk in vendor/lineage-priv sets PRODUCT_DEFAULT_DEV_CERTIFICATE; without it the build silently falls back to the AOSP test key and recovery refuses the OTA.
$(if $(wildcard vendor/lineage-priv/keys/keys.mk),,$(warning vendor/lineage-priv/keys/keys.mk not found: this build would be signed with the AOSP test key))
-include vendor/lineage-priv/keys/keys.mk

PRODUCT_NAME := calyx_FroggerPro
