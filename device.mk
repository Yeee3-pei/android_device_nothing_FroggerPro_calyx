#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, hardware/qcom-caf/common/common.mk)
$(call inherit-product, vendor/nothing/FroggerPro/FroggerPro-vendor.mk)
# Vendor variants of the same modules, built with the .vendor suffix so they land in vendor.
$(call inherit-product-if-exists, vendor/nothing/FroggerPro/extra_vendor_variant.mk)

# extra_vendor_fill*.mk deliberately not inherited: 1,030 copies + 61 modules stops at the logo (same copies with 0 modules boots).
# PRODUCT_PACKAGES module names make Soong rebuild from source instead of shipping vendor binaries.

# Display/GPU stack from stock blobs: with no copy rules the image carries the source stack, whose libsdmcore aborts the composer and takes SF down. prefer:true prebuilt avoids the duplicate-output clash.
$(call inherit-product-if-exists, vendor/nothing/FroggerPro/display_prebuilts.mk)
# Face HAL reads /vendor/etc/license.lic directly and fails registration without it.
# Top-level Adreno symlink rules live in Android.mk ($(TARGET_OUT_VENDOR) undefined during product-mk parse).

# A/B
# Virtual A/B deliberately off: stock/booting images carry metadata 10.0, two slots, no virtual_ab_device flag; vabc_features.mk produces 10.2/3 slots + the flag, which the bootloader rejects.

AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_system=true \
    POSTINSTALL_PATH_system=system/bin/otapreopt_script \
    FILESYSTEM_TYPE_system=erofs \
    POSTINSTALL_OPTIONAL_system=true

AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_vendor=true \
    POSTINSTALL_PATH_vendor=bin/checkpoint_gc \
    FILESYSTEM_TYPE_vendor=erofs \
    POSTINSTALL_OPTIONAL_vendor=true

PRODUCT_PACKAGES += \
    checkpoint_gc \
    otapreopt_script

# No PRODUCT_VIRTUAL_AB_COMPRESSION_METHOD: the setting only applies to virtual A/B.

# API
PRODUCT_SHIPPING_API_LEVEL := 36
# Do not remove: drives hardware/lineage/compat vendorcompat module names; without it soong fails with "module already defined".

# Adreno
PRODUCT_COPY_FILES += \
    device/nothing/FroggerPro/config/apns-conf.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/apns-conf.xml \
    frameworks/native/data/etc/android.hardware.opengles.aep.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.opengles.aep.xml \
    frameworks/native/data/etc/android.hardware.vulkan.compute-0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.compute-0.xml \
    device/nothing/FroggerPro/camera/morpho_eis_cfg.json:$(TARGET_COPY_OUT_VENDOR)/etc/camera/morpho_eis_cfg.json \
    frameworks/native/data/etc/android.hardware.vulkan.level-1.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.level-1.xml \
    frameworks/native/data/etc/android.hardware.vulkan.version-1_1.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.version-1_1.xml \
    frameworks/native/data/etc/android.hardware.vulkan.version-1_3.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.version-1_3.xml

# Audio
PRODUCT_PACKAGES += \
    audio.bluetooth.default \
    audio.r_submix.default \
    audio.usbv2.default \
    libhapticgenerator \
    qtiaudiohalvendorextn \
    qti-audio-types-aidl-V1-ndk.vendor

PRODUCT_PACKAGES += \
    android.hardware.soundtrigger3-V1-ndk.vendor \
    android.hardware.audio.effect-V2-ndk.vendor \
    android.media.audio.common.types-V3-ndk.vendor \
    android.hardware.audio.common-V1-ndk.vendor \
    android.hardware.audio.core-V2-ndk.vendor \
    android.hardware.audio.core.sounddose-V3-ndk.vendor \
    android.hardware.audio.core.sounddose-V1-ndk.vendor \
    libalsautilsv2.vendor \
    libaudioaidlcommon.vendor \
    libaudioutils_shim \
    libmediautils_vendor.vendor \
    libmemunreachable.vendor

AUDIO_HAL_DIR := hardware/qcom-caf/sm8750/audio/primary-hal
CONFIG_HAL_SRC_DIR := $(AUDIO_HAL_DIR)/configs/sun
CONFIG_PAL_SRC_DIR := $(AUDIO_HAL_DIR)/../pal/configs/sun

# Ship both stock audio_policy_configuration.xml files: the full /vendor/etc one xi:includes default_volume_tables.xml; installing only the 9,999-byte SKU file zeroes every stream's max volume.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/conf/audio/audio_module_config_primary.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/audio_module_config_primary.xml \
    $(LOCAL_PATH)/conf/audio/mixer_paths_kera_qrd.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_kera/mixer_paths_kera_qrd.xml \
    $(LOCAL_PATH)/conf/audio/resourcemanager_kera_qrd.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_kera/resourcemanager_kera_qrd.xml \
    $(LOCAL_PATH)/conf/audio/quasar_config.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_kera/quasar_config.xml \
    $(LOCAL_PATH)/conf/audio/default_volume_tables.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_kera/default_volume_tables.xml \
    $(LOCAL_PATH)/conf/audio/default_volume_tables.xml:$(TARGET_COPY_OUT_VENDOR)/etc/default_volume_tables.xml \
    $(LOCAL_PATH)/conf/audio/usecaseKvManager.xml:$(TARGET_COPY_OUT_VENDOR)/etc/usecaseKvManager.xml \
    $(LOCAL_PATH)/conf/audio/audio_policy_volumes.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_kera/audio_policy_volumes.xml \
    $(LOCAL_PATH)/conf/audio/audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_kera/audio_policy_configuration.xml \
    vendor/nothing/FroggerPro/etc/audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_configuration.xml \
    $(LOCAL_PATH)/conf/audio/audio_effects.conf:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_kera/audio_effects.conf \
    $(LOCAL_PATH)/conf/audio/audio_effects.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_kera/audio_effects.xml \
    $(LOCAL_PATH)/conf/audio/audio_effects.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_effects.xml \
    $(LOCAL_PATH)/conf/audio/audio_effects_config.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/audio_effects_config.xml \
    $(LOCAL_PATH)/conf/audio/backend_conf.xml:$(TARGET_COPY_OUT_VENDOR)/etc/backend_conf.xml

PRODUCT_COPY_FILES += \
    $(CONFIG_HAL_SRC_DIR)/mem_logger_config.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mem_logger_config.xml \
    $(CONFIG_HAL_SRC_DIR)/microphone_characteristics.xml:$(TARGET_COPY_OUT_VENDOR)/etc/microphone_characteristics.xml \
    $(CONFIG_HAL_SRC_DIR)/vendor_audio_interfaces.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/vendor_audio_interfaces.xml \
    $(CONFIG_PAL_SRC_DIR)/Hapticsconfig.xml:$(TARGET_COPY_OUT_VENDOR)/etc/Hapticsconfig.xml \
    $(CONFIG_PAL_SRC_DIR)/card-defs.xml:$(TARGET_COPY_OUT_VENDOR)/etc/card-defs.xml

PRODUCT_COPY_FILES += \
    frameworks/av/services/audiopolicy/config/stub_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/stub_audio_policy_configuration.xml \
    frameworks/av/services/audiopolicy/config/a2dp_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/a2dp_audio_policy_configuration.xml \
    frameworks/av/services/audiopolicy/config/r_submix_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_kera/r_submix_audio_policy_configuration.xml \
    frameworks/av/services/audiopolicy/config/r_submix_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/r_submix_audio_policy_configuration.xml \
    frameworks/av/services/audiopolicy/config/usb_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/usb_audio_policy_configuration.xml
    
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.audio.low_latency.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.audio.low_latency.xml \
    frameworks/native/data/etc/android.hardware.audio.pro.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.audio.pro.xml \
    frameworks/native/data/etc/android.hardware.sensor.dynamic.head_tracker.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.dynamic.head_tracker.xml \
    frameworks/native/data/etc/android.software.midi.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.midi.xml

# AxionFX
$(call inherit-product-if-exists, packages/apps/AxionFx/config.mk)

# Bluetooth
PRODUCT_PACKAGES += \
    android.hardware.bluetooth.audio-impl \
    android.hardware.bluetooth.audio-V4-ndk.vendor

# bluetooth_a2dp_offload_prop is system-typed: declaring it in vendor.prop is dropped by the prop-checker, so A2DP offload never enabled and PAL refused PCM fallback.
PRODUCT_SYSTEM_PROPERTIES += \
    ro.bluetooth.a2dp_offload.supported=true

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.bluetooth_le.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth_le.xml \
    frameworks/native/data/etc/android.hardware.bluetooth.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth.xml

# Biometrics
PRODUCT_PACKAGES += \
    android.hardware.biometrics.fingerprint-service.nothing

$(call soong_config_set_bool,nothing_fingerprint,use_lhbm,true)

# TARGET_HAS_UDFPS intentionally unset: it gates vendor/addons UdfpsAnimations, a 146 MB assets APK; super headroom is ~2 MB so check_all_partition_sizes fails.
# shortcut: no udfps animation picker; revisit only if a partition diet frees >150 MB.

# libwfdaac_vendor: install BY MODULE NAME (Soong module with install rule was not in PRODUCT_PACKAGES); a copy rule collides with the module (Makefile:148).
PRODUCT_PACKAGES += libwfdaac_vendor
# android.hardware.drm-V1-ndk: install by module name; the staged stock copy would collide (Makefile:148).
PRODUCT_PACKAGES += android.hardware.drm-V1-ndk.vendor
# power.stats HAL kept out: Nothing's proprietary HAL reads a downstream-kernel-only sysfs node absent from our kernel -> hourly FATAL -> system_server soft reboot. Restore only with the nt_ stats kernel patch.

# HALs kept out because the 11-01 blob-list rollback dropped their /vendor/bin entries while keeping .rc (declared-but-absent binaries hang boot). Binaries staged under proprietary/.
PRODUCT_COPY_FILES += \
    vendor/nothing/FroggerPro/proprietary/vendor/bin/wfdhdcphalservice:$(TARGET_COPY_OUT_VENDOR)/bin/wfdhdcphalservice \
    vendor/nothing/FroggerPro/proprietary/vendor/bin/wfdvndservice:$(TARGET_COPY_OUT_VENDOR)/bin/wfdvndservice \
    vendor/nothing/FroggerPro/proprietary/vendor/bin/wifidisplayhalservice:$(TARGET_COPY_OUT_VENDOR)/bin/wifidisplayhalservice
# wfd trio needs its full DT_NEEDED closure staged (expanded with readelf to fixed point); partial libs CAN-LINK-loop boot at the eye logo.
PRODUCT_COPY_FILES += \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libFileMux_proprietary.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libFileMux_proprietary.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libmmosal_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libmmosal_vendor.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libmmrtpdecoder_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libmmrtpdecoder_vendor.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libmmrtpencoder_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libmmrtpencoder_vendor.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfdcodecv4l2_proprietary.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfdcodecv4l2_proprietary.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfdcommonutils_proprietary.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfdcommonutils_proprietary.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfdconfigutils_proprietary.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfdconfigutils_proprietary.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfddisplayconfig_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfddisplayconfig_vendor.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfdhdcpcp.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfdhdcpcp.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfdhdcpservice_proprietary.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfdhdcpservice_proprietary.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfdmminterface_proprietary.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfdmminterface_proprietary.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfdmmservice_proprietary.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfdmmservice_proprietary.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfdmmsrc_proprietary.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfdmmsrc_proprietary.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfdmodulehdcpsession.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfdmodulehdcpsession.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfdrtsp_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfdrtsp_vendor.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfdsessionmodule.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfdsessionmodule.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfdsourcesession_proprietary.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfdsourcesession_proprietary.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfdsourcesm_proprietary.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfdsourcesm_proprietary.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfduibcinterface_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfduibcinterface_vendor.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfduibcsink_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfduibcsink_vendor.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfduibcsinkinterface_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfduibcsinkinterface_vendor.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfduibcsrc_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfduibcsrc_vendor.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfduibcsrcinterface_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfduibcsrcinterface_vendor.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/libwfdutils_proprietary.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwfdutils_proprietary.so \
    vendor/nothing/FroggerPro/proprietary/vendor/lib64/vendor.qti.hardware.wifidisplaysessionl@1.0-halimpl.so:$(TARGET_COPY_OUT_VENDOR)/lib64/vendor.qti.hardware.wifidisplaysessionl@1.0-halimpl.so

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.fingerprint.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.fingerprint.xml

# Boot Control
PRODUCT_PACKAGES += \
    android.hardware.boot-service.qti \
    android.hardware.boot-service.qti.recovery

# Camera
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.camera.concurrent.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.concurrent.xml \
    frameworks/native/data/etc/android.hardware.camera.flash-autofocus.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.flash-autofocus.xml \
    frameworks/native/data/etc/android.hardware.camera.front.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.front.xml \
    frameworks/native/data/etc/android.hardware.camera.full.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.full.xml \
    frameworks/native/data/etc/android.hardware.camera.raw.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.raw.xml

PRODUCT_PACKAGES += \
    vendor.qti.hardware.display.config-V2-ndk.vendor

# DRM
PRODUCT_PACKAGES += \
    android.hardware.drm-service.clearkey

# Dalvik
$(call inherit-product, frameworks/native/build/phone-xhdpi-8192-dalvik-heap.mk)

# DeviceExtras
PRODUCT_PACKAGES += \
    DeviceExtras

# Display
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/conf/display/display_id_4630947050240568210.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630947050240568210.xml \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml \
    hardware/qcom-caf/sm8750/display/core/config/sdm_display_resolution_extn.xml:$(TARGET_COPY_OUT_VENDOR)/etc/display/sdm_display_resolution_extn.xml \
    hardware/qcom-caf/sm8750/display/core/snapalloc/resources/camera_alignments.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/camera_alignments.json \
    hardware/qcom-caf/sm8750/display/core/snapalloc/resources/cpu_alignments.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/cpu_alignments.json \
    hardware/qcom-caf/sm8750/display/core/snapalloc/resources/default_alignments.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/default_alignments.json \
    hardware/qcom-caf/sm8750/display/core/snapalloc/resources/display_alignments.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/display_alignments.json \
    hardware/qcom-caf/sm8750/display/core/snapalloc/resources/formats.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/formats.json \
    hardware/qcom-caf/sm8750/display/core/snapalloc/resources/graphics_alignments.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/graphics_alignments.json \
    hardware/qcom-caf/sm8750/display/core/snapalloc/resources/ubwc_alignments.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/ubwc_alignments.json \
    hardware/qcom-caf/sm8750/display/core/snapalloc/resources/video_alignments.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/video_alignments.json

PRODUCT_PACKAGES += \
    android.hardware.graphics.mapper@4.0-impl-qti-display \
    init.qti.display_boot.rc \
    init.qti.display_boot.sh \
    libqdMetaData \
    vendor.qti.hardware.display.allocator-service \
    vendor.qti.hardware.display.composer-service \
    vendor.qti.hardware.display.demura-service \
    vendor.qti.hardware.display.snapalloc-impl \
    vendor.qti.hardware.memtrack-service

# eUICC
$(foreach sku, EEA JPN ROW TUR, \
    $(eval PRODUCT_COPY_FILES += \
        frameworks/native/data/etc/android.hardware.telephony.euicc.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/sku_$(sku)/android.hardware.telephony.euicc.xml))

PRODUCT_PACKAGES += \
    NothingEsimSwitcher

# Fastboot
PRODUCT_PACKAGES += \
    android.hardware.fastboot-service.example_recovery

# FeliCa
PRODUCT_PACKAGES += \
    NothingFelicaDisabler

# GPS
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.location.gps.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.location.gps.xml

# Graphics
PRODUCT_PACKAGES += \
    android.hardware.graphics.allocator-V1-ndk.vendor
    
# Glyph
PRODUCT_PACKAGES += \
    HieroGlyphFroggerPro

# HIDL
PRODUCT_HIDL_ENABLED := true

PRODUCT_PACKAGES += \
    android.hidl.allocator@1.0-service \
    android.hidl.memory@1.0-impl \
    hwservicemanager

# Handheld
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/handheld_core_hardware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/handheld_core_hardware.xml

# Health
PRODUCT_PACKAGES += \
    android.hardware.health-service.qti \
    android.hardware.health-service.qti_recovery

# IPA
PRODUCT_PACKAGES += \
    IPACM_Filter_cfg.xml \
    IPACM_cfg.xml \
    ipacm

# Init
# The fstab must sit under first_stage_ramdisk/ in the vendor ramdisk; otherwise first-stage init cannot find /super and boot stops at the logo with no USB.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/init/fstab.default:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.default

PRODUCT_PACKAGES += \
    fstab.default \
    fstab.default.vendor_ramdisk \
    fstab.zram.2g \
    fstab.zram.4g \
    fstab.zram.6g \
    init.class_main.sh \
    init.froggerpro.rc \
    init.froggerpro.zram.rc \
    init.qcom.early_boot.sh \
    init.qcom.post_boot.sh \
    init.qcom.rc \
    init.qcom.recovery.rc \
    init.qcom.sh \
    init.target.rc \
    ueventd.froggerpro.rc \
    ueventd.qcom.rc

# Keylayout
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/conf/keylayout/gpio-keys.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/gpio-keys.kl

# Keymint attestation feature XMLs removed: QCOM TEE returns ATTESTATION_KEYS_NOT_PROVISIONED, so declaring the features is a false CTS claim.
# shortcut: re-add only if attestation keys ever get provisioned on this tree.

PRODUCT_PACKAGES += \
    android.hardware.hardware_keystore_V3.xml

# Open-source gallery: CTS testViewImageDir/VideoDir need a VIEW handler for
# content://media URIs; Lineage Gallery (GPL) is in-tree, Calyx ships none.
PRODUCT_PACKAGES += \
    Gallery

PRODUCT_PACKAGES += \
    vendor.lineage.health-service.default

# LiveDisplay
$(call soong_config_set_bool,livedisplay_sdm,enable_dm,false)

PRODUCT_PACKAGES += \
    vendor.lineage.livedisplay-service.sdm

# Media
PRODUCT_COPY_FILES += \
    frameworks/av/media/libstagefright/data/media_codecs_google_audio.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_audio.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_c2.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_c2.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_c2_audio.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_c2_audio.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_c2_video.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_c2_video.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_telephony.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_telephony.xml

# NFC
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.nfc.hcef.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.nfc.hcef.xml \
    frameworks/native/data/etc/android.hardware.nfc.hce.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.nfc.hce.xml \
    frameworks/native/data/etc/android.hardware.nfc.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.nfc.xml \
    frameworks/native/data/etc/com.android.nfc_extras.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/com.android.nfc_extras.xml \
    frameworks/native/data/etc/com.nxp.mifare.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/com.nxp.mifare.xml

PRODUCT_PACKAGES += \
    android.hardware.nfc-service.st

# Overlays
PRODUCT_ENFORCE_RRO_TARGETS := *

DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay-lineage

PRODUCT_PACKAGES += \
    FroggerProApertureDevOverlay \
    FroggerProApertureOverlay \
    FroggerProEuiccOverlay \
    FroggerProFrameworksOverlay \
    FroggerProSettingsOverlay \
    FroggerProSettingsProviderOverlay \
    FroggerProSystemUIOverlay \
    FroggerProTelecommOverlay \
    FroggerProTelephonyOverlay \
    FroggerProWifiOverlay

# Page Size
# Stock vendor blobs are 4 KiB-page built; the 16 KiB prebuilt check would abort on them.
PRODUCT_CHECK_PREBUILT_MAX_PAGE_SIZE := false

# Partitions
PRODUCT_BUILD_PVMFW_IMAGE := true
PRODUCT_BUILD_RECOVERY_IMAGE := true
PRODUCT_USE_DYNAMIC_PARTITIONS := true


PRODUCT_PACKAGES += \
    vendor_bt_firmware_mountpoint \
    vendor_dsp_mountpoint \
    vendor_firmware_mnt_mountpoint

# Power
PRODUCT_PACKAGES += \
    android.hardware.power-service.lineage-libperfmgr \
    libqti-perfd-client

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/conf/powerhint.json:$(TARGET_COPY_OUT_VENDOR)/etc/powerhint.json

# Properties
TARGET_ODM_PROP += $(DEVICE_PATH)/odm.prop
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/product.prop
TARGET_SYSTEM_EXT_PROP += $(DEVICE_PATH)/system_ext.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Project ID Quota
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# QSPA
PRODUCT_PACKAGES += \
    qspa_vendor.rc \
    vendor.qti.qspa-service

# Ramdisk
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic_ramdisk.mk)

# Secure Element
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.nfc.ese.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/sku_JPN/android.hardware.nfc.ese.xml \
    frameworks/native/data/etc/android.hardware.se.omapi.ese.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/sku_JPN/android.hardware.se.omapi.ese.xml \
    frameworks/native/data/etc/android.hardware.se.omapi.uicc.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/sku_JPN/android.hardware.se.omapi.uicc.xml

# Security
# Security patch values must never go backwards: written into the vendor AVB footer, and a value below the device floor makes the bootloader drop to recovery instead of booting. Moving a value back requires a data reset first.
BOOT_SECURITY_PATCH := 2026-09-01
INIT_BOOT_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)
ODM_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)
SYSTEM_DLKM_SECURITY_PATCH := $(BOOT_SECURITY_PATCH)
VENDOR_DLKM_SECURITY_PATCH := 2026-03-05
VENDOR_SECURITY_PATCH := 2026-05-01

# Sensors
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.sensor.accelerometer.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/sku_kera/android.hardware.sensor.accelerometer.xml \
    frameworks/native/data/etc/android.hardware.sensor.dynamic.head_tracker.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/sku_kera/android.hardware.sensor.dynamic.head_tracker.xml \
    frameworks/native/data/etc/android.hardware.sensor.compass.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/sku_kera/android.hardware.sensor.compass.xml \
    frameworks/native/data/etc/android.hardware.sensor.stepcounter.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/sku_kera/android.hardware.sensor.stepcounter.xml \
    frameworks/native/data/etc/android.hardware.sensor.proximity.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/sku_kera/android.hardware.sensor.proximity.xml \
    frameworks/native/data/etc/android.hardware.sensor.stepdetector.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/sku_kera/android.hardware.sensor.stepdetector.xml \
    frameworks/native/data/etc/android.hardware.sensor.light.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/sku_kera/android.hardware.sensor.light.xml \
    frameworks/native/data/etc/android.hardware.sensor.gyroscope.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/sku_kera/android.hardware.sensor.gyroscope.xml

TP_SYSFS_PATH := /sys/devices/platform/soc/8c0000.qcom,qupv3_2_geni_se/880000.spi/spi_master/spi8/spi8.0

$(call soong_config_set,nothing_sensors,tp_single_tap_path,$(TP_SYSFS_PATH)/fts_gesture_single_tap_pressed)
$(call soong_config_set,nothing_sensors,tp_single_tap_enabled_path,$(TP_SYSFS_PATH)/fts_gesture_single_tap_enabled)
$(call soong_config_set,nothing_sensors,tp_single_tap_coords_path,/proc/touchpanel/gesture_code)

$(call soong_config_set,nothing_sensors,tp_udfps_path,$(TP_SYSFS_PATH)/fts_fod_pressed)

PRODUCT_PACKAGES += \
    sensors.nothing \
    sensors.dynamic_sensor_hal

# SKUs
$(foreach sku, EEA JPN IND TUR, \
    $(eval PRODUCT_COPY_FILES += \
        $(LOCAL_PATH)/sku/build_$(sku).prop:$(TARGET_COPY_OUT_ODM)/etc/build_$(sku).prop))
        
# Soong
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH) \
    hardware/google/interfaces \
    hardware/google/pixel \
    $(if $(wildcard hardware/calyx/interfaces),hardware/calyx,hardware/lineage)/interfaces/power-libperfmgr \
    hardware/qcom-caf/common/libqti-perfd-client \
    vendor/nothing/FroggerPro \
    vendor/nothing/NanoGlyph \
    packages/apps/HieroGlyph \
    packages/apps/GlyphBridge

# Storage
PRODUCT_CHARACTERISTICS := nosdcard

# Telephony
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.telephony.cdma.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.telephony.cdma.xml \
    frameworks/native/data/etc/android.hardware.telephony.gsm.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.telephony.gsm.xml \
    frameworks/native/data/etc/android.hardware.telephony.ims.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.telephony.ims.xml \
    frameworks/native/data/etc/android.hardware.telephony.mbms.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.telephony.mbms.xml \
    frameworks/native/data/etc/android.software.sip.voip.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.sip.voip.xml

PRODUCT_PACKAGES += \
    extphonelib \
    extphonelib-product \
    extphonelib.xml \
    extphonelib_product.xml \
    ims-ext-common \
    ims_ext_common.xml \
    qti-telephony-hidl-wrapper \
    qti-telephony-hidl-wrapper-prd \
    qti-telephony-utils \
    qti_telephony_hidl_wrapper.xml \
    qti_telephony_hidl_wrapper_prd.xml \
    qti_telephony_utils.xml \
    telephony-ext

PRODUCT_BOOT_JARS += \
    telephony-ext

# Thermal
PRODUCT_PACKAGES += \
    android.hardware.thermal-service.qti

# USB
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.usb.accessory.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.usb.accessory.xml \
    frameworks/native/data/etc/android.hardware.usb.host.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.usb.host.xml

PRODUCT_PACKAGES += \
    android.hardware.usb.gadget-service.qti \
    android.hardware.usb-service.qti \
    init.qcom.usb.rc \
    init.qcom.usb.sh \
    usb_compositions.conf

PRODUCT_SOONG_NAMESPACES += \
    vendor/qcom/opensource/usb/etc

# Update Engine
PRODUCT_PACKAGES += \
    update_engine \
    update_engine_sideload \
    update_verifier

# Vendor Service Manager
PRODUCT_PACKAGES += \
    vndservicemanager

# Verified Boot
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.software.verified_boot.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.verified_boot.xml

# Vibrator
# Uses the vendor blob rather than a same-named source build, which makes init drop every
# service of that name.

# Wi-Fi
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.wifi.aware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.wifi.aware.xml \
    frameworks/native/data/etc/android.hardware.wifi.direct.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.wifi.direct.xml \
    frameworks/native/data/etc/android.hardware.wifi.passpoint.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.wifi.passpoint.xml \
    frameworks/native/data/etc/android.hardware.wifi.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.wifi.xml \
    frameworks/native/data/etc/android.software.ipsec_tunnels.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.ipsec_tunnels.xml

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/conf/wifi/WCNSS_qcom_cfg.ini:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/qca6750/WCNSS_qcom_cfg.ini

PRODUCT_PACKAGES += \
    android.hardware.wifi-service \
    firmware_WCNSS_qcom_cfg.ini_symlink \
    firmware_wlanmdsp.otaupdate_symlink \
    firmware_wlan_mac.bin_symlink \
    hostapd \
    libwifi-hal-ctrl \
    libwifi-hal-qcom \
    wpa_supplicant \
    wpa_supplicant.conf


# Keep logcatd + MTP: an always-on logcat is the only window onto first-stage failures (no USB before the framework); USB debugging stays with developer options.

# ro.config.* is system-typed (systemsound_config_prop); PRODUCT_PROPERTY_OVERRIDES
# lands in vendor build.prop on A16 and init silently drops it — must go system-side.
PRODUCT_SYSTEM_PROPERTIES += \
    ro.config.media_vol_steps=25

# AudioService hardcodes music max volume 15 unless ro.config.media_vol_steps is set; 25 restores fine-grained steps for BT absolute volume (AvrcpVolumeManager derives its max from the stream max).

# Nothing Ndot fonts, installed by fonts.mk.
-include device/nothing/FroggerPro/fonts.mk

# Media profile override, installed by media.mk.
-include device/nothing/FroggerPro/media.mk

# Vendor task profile overlay, installed by task_profiles.mk.
-include device/nothing/FroggerPro/task_profiles.mk

# Vendor blobs this tree installs itself, installed by vendor_blobs.mk.
-include device/nothing/FroggerPro/vendor_blobs.mk

# ODM content ported as copies (FT test config + strongbox VINTF); shipped by the verified-good image.
$(call inherit-product, vendor/nothing/FroggerPro/odm_content.mk)

# VINTF metadata cannot ship via PRODUCT_COPY_FILES (Makefile:148), so DEVICE_MANIFEST_FILE.
# Face/facsvc/camera/stability/thermal/vibrator/wifilearner fragments excluded: each either stops at the logo or names a HAL not in the image.

# VINTF for the local vibrator HAL, whose binary is present.
DEVICE_MANIFEST_FILE += vendor/nothing/FroggerPro/etc/vintf/manifest/android.hardware.vibrator.service.froggerpro-richtap.xml

# These stock HALs call AIBinder_markVintfStability and abort when their fqname is missing from the device manifest (same failure class as sensors).
DEVICE_MANIFEST_FILE += \
    vendor/nothing/FroggerPro/etc/vintf/manifest/vendor.qti.hardware.servicetrackeraidl-service.xml \
    vendor/nothing/FroggerPro/etc/vintf/manifest/vendor.qti.hardware.lights.service.xml \
    vendor/nothing/FroggerPro/etc/vintf/manifest/android.hardware.biometrics.face-service.noth.xml \
    vendor/nothing/FroggerPro/etc/vintf/manifest/vendor.noth.hardware.thermal-service.xml \
    vendor/nothing/FroggerPro/etc/vintf/manifest/vendor.qti.memory.pasrmanager-service.xml \
    vendor/nothing/FroggerPro/etc/vintf/manifest/android.hardware.drm-service.xml \
    vendor/nothing/FroggerPro/etc/vintf/manifest/vendor.qti.hardware.wifidisplaysession-service.xml

# pasrmanager is a oneshot service: a refused registration aborts it before init ever marks it restarting, so it won't show in init.svc greps.

# com.nothing.features_vnd.xml ships via FroggerPro-vendor.mk (stock proprietary version).

# Camera V1 AIDL libs the stock vendor ships alongside V2.
PRODUCT_PACKAGES += \
    vendor.qti.hardware.camera.aon-V1-ndk \
    vendor.qti.hardware.camera.offlinecamera-V1-ndk

# Stock system/etc/permissions we lacked
PRODUCT_COPY_FILES += \
    device/nothing/FroggerPro/system_permissions/GoogleDocumentsUI_permissions.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/GoogleDocumentsUI_permissions.xml \
    device/nothing/FroggerPro/system_permissions/GoogleNetworkStack_permissions.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/GoogleNetworkStack_permissions.xml \
    device/nothing/FroggerPro/system_permissions/com.nothing.appservice.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/com.nothing.appservice.xml \
    device/nothing/FroggerPro/system_permissions/com.nothing.generateringtoneservice.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/com.nothing.generateringtoneservice.xml \
    device/nothing/FroggerPro/system_permissions/com.nothing.ntessentialrecorder.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/com.nothing.ntessentialrecorder.xml \
    device/nothing/FroggerPro/system_permissions/com.nothing.ntessentialspace.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/com.nothing.ntessentialspace.xml \
    device/nothing/FroggerPro/system_permissions/com.nothing.smartcenter.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/com.nothing.smartcenter.xml \
    device/nothing/FroggerPro/system_permissions/com.nothing.soundrecorder.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/com.nothing.soundrecorder.xml \
    device/nothing/FroggerPro/system_permissions/com.nxp.mifare.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/com.nxp.mifare.xml \
    device/nothing/FroggerPro/system_permissions/privapp-permissions-com.nothing.factorytool.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-com.nothing.factorytool.xml \
    device/nothing/FroggerPro/system_permissions/privapp-permissions-google-system.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-google-system.xml \
    device/nothing/FroggerPro/system_permissions/privapp-permissions-qti.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-qti.xml \
    device/nothing/FroggerPro/system_permissions/uimremoteclient.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/uimremoteclient.xml \
    device/nothing/FroggerPro/system_permissions/uimremoteserver.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/uimremoteserver.xml

# Product permission + overlay partition order
PRODUCT_COPY_FILES += \
    device/nothing/FroggerPro/product_overlay/partition_order.xml:$(TARGET_COPY_OUT_PRODUCT)/overlay/partition_order.xml


# RRO overlays shipped as prebuilt APK modules


# RRO overlays -> /product/overlay (prebuilt modules above)
PRODUCT_PACKAGES += \
    CIT_FroggerPro \
    CaptivePortalLoginFrameworkOverlay \
    CardLib_glyph_13_overlay \
    CarrierConfigResCommon_Sys \
    CarrierConfig_Sys_All \
    CellBroadcastReceiverResCommon_Sys \
    CellBroadcastService_All \
    EssentialSpace_All \
    EssentialSpace_FroggerPro \
    ExtraDark_EssentialIntelligence \
    ExtraDark_EssentialRecorder \
    ExtraDark_EssentialSpace \
    ExtraDark_HearthStone \
    ExtraDark_IntentResolver \
    ExtraDark_Launcher \
    ExtraDark_NothingAccountOverlay \
    ExtraDark_NothingSettingsOverlay \
    ExtraDark_NtThirdParty \
    ExtraDark_PermissionControllerOverlay \
    ExtraDark_SettingsIntelligenceOverlay \
    ExtraDark_SystemUI \
    ExtraDark_UserGuide \
    ExtraDark_Wallpaper \
    ExtraDark_Weather \
    FrameworksResCommon_Sys \
    FrameworksResCommon_Sys_FroggerPro \
    FrameworksResCommon_Sys_FroggerPro_EEA \
    FrameworksResCommon_Sys_FroggerPro_IND \
    FrameworksResCommon_Sys_FroggerPro_JPN \
    FrameworksResCommon_Sys_FroggerPro_ROW \
    FrameworksResCommon_Sys_FroggerPro_TUR \
    FrameworksResNonModem_Sys \
    GmsConfigOverlayADVerifier \
    GmsConfigOverlayASI \
    GmsConfigOverlayCommon \
    GmsConfigOverlayComms \
    GmsConfigOverlayGSA \
    GmsConfigOverlayGeotz \
    GmsConfigOverlayHealthConnect \
    GmsConfigOverlayODAD \
    GmsConfigOverlayPersonalSafety \
    GmsConfigOverlayPhotos \
    GmsConfigOverlaySearchSelector \
    GmsConfigOverlayTetheringEntitlement \
    GoogleDeviceLockControllerOverlay \
    GoogleDocumentsUIOverlay \
    GoogleHealthFitnessFrameworkOverlay \
    GooglePermissionControllerFrameworkOverlay \
    GooglePermissionControllerOverlay \
        NcmTetheringResCommonGMS_Sys \
    NcmTetheringResCommon_Sys \
    NetworkStack_All \
    NetworkStack_All_ChinaNw \
    NtConnectivityOverlay_All \
    NtGmsConfigOverlaySafetyCenter \
    NtGmsConfigOverlaySettings \
    NtGmsConfigOverlaySettingsProvider \
    NtGmsConfigOverlaySystemUI \
    NtGmsVBAOverlayRegionALL \
    NtGmsVBAOverlayRegionEEA \
    NtGmsVBAOverlayRegionIND \
    NtGmsVBAOverlayRegionJPN \
    NtGmsVBAOverlayRegionProEEA \
    NtGmsVBAOverlayRegionProIND \
    NtGmsVBAOverlayRegionProJPN \
    NtGmsVBAOverlayRegionProROW \
    NtGmsVBAOverlayRegionProTUR \
    NtGmsVBAOverlayRegionROW \
    NtGmsVBAOverlayRegionTUR \
    NtPermissionControllerOverlay \
    NtPersonalSafetyConfigOverlaySettings \
    NtThirdParty_All \
    NtThirdParty_FroggerPro \
    NtTurboConfigOverlaySettings \
    SettingsProvider_All \
    SettingsResCommon_Sys \
    Settings_All \
    SystemUIResCommon_Sys \
    SystemUI_All \
    TeleService_Overlay_FroggerPro \
    TelecommResCommon_Sys \
    WifiResCommonMainline_Sys \
    WifiResCommon_Sys \
    aptxalsOverlay

# qti telephony utils permission: AOSP/QTI prebuilt_etc module in vendor/codeaurora/telephony/qti-utils
PRODUCT_PACKAGES += qti_telephony_utils_prd.xml

# Device-tree permission XMLs not installed by any module
PRODUCT_COPY_FILES += \
    device/nothing/FroggerPro/permissions/RemoteSimlock.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/RemoteSimlock.xml \
    device/nothing/FroggerPro/permissions/RemoteSimlockManager.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/RemoteSimlockManager.xml \
    device/nothing/FroggerPro/permissions/UimGba.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/UimGba.xml \
    device/nothing/FroggerPro/permissions/UimGbaManager.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/UimGbaManager.xml \
    device/nothing/FroggerPro/permissions/UimService.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/UimService.xml \
    device/nothing/FroggerPro/permissions/privapp-permissions-ANGLE.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-ANGLE.xml \
    device/nothing/FroggerPro/permissions/privapp-permissions-google-comms-suite.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-google-comms-suite.xml \
    device/nothing/FroggerPro/permissions/privapp-permissions-google-product.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-google-product.xml \
    device/nothing/FroggerPro/permissions/telephony_product_privapp-permissions-qti.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/telephony_product_privapp-permissions-qti.xml

# Stock boot jars required on the boot classpath: qcrilmsgtunnel crashes on every RRC report without nt-telephony-interface.
PRODUCT_BOOT_JARS += \
    nt-telephony-interface \
    nt-framework \
    tcmiface \
    qcom.fmradio \
    QPerformance \
    UxPerformance \
    WfdCommon

# Force ultrawide sensor mode 1 everywhere: Nothing's chi override applies it only to its own modes; other apps get mode 4, which freezes 1080p60 on the rear camera.
PRODUCT_VENDOR_PROPERTIES += \
    vendor.camera.nothing.sensormode=1

# Merged qti-telephony-common jar + FroggerTelephonyComponentFactory (PhoneSwitcher bypass); telephony_injection.xml loads it by path — see frogger-bridge/.
PRODUCT_COPY_FILES += \
    vendor/nothing/FroggerPro/proprietary/system_ext/framework/qti-telephony-common-frogger.jar:system_ext/framework/qti-telephony-common-frogger.jar

# volte_available override needed: stock firmware gets it from Google Carrier Services (absent here); without it the framework never enables modem IMS and calls die in CSFB.
PRODUCT_PRODUCT_PROPERTIES += \
    persist.dbg.volte_avail_ovr=1
