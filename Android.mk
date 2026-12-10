# Creates the /vendor/lib64 Adreno symlinks into lib64/egl/ (PRODUCT_COPY_FILES cannot make symlinks).
# Must live in Android.mk: $(TARGET_OUT_VENDOR) is undefined during product-mk parse, and kati rejects a real file depending on a PHONY target.
LOCAL_PATH := $(call my-dir)

# No rule here: the vendor file list declares these symlinks (SYMLINK=); a second rule would be a duplicate target.

# Device-tree prebuilt RRO overlays (89 APKs) installed to /product/overlay.
include $(LOCAL_PATH)/product_overlay/overlay.mk
