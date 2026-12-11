# Nothing Ndot fonts, extracted from the stock full OTA (system/fonts).
# Installed to /product/fonts/ because that is the directory the framework scans for OEM fonts;
# the matching families are declared in the /product/etc/fonts_customization.xml that
# packages/overlays/Lineage provides.
PRODUCT_COPY_FILES += \
    vendor/nothing/FroggerPro/proprietary/system/fonts/Ndot-55.otf:$(TARGET_COPY_OUT_PRODUCT)/fonts/Ndot-55.otf \
    vendor/nothing/FroggerPro/proprietary/system/fonts/Ndot-57.otf:$(TARGET_COPY_OUT_PRODUCT)/fonts/Ndot-57.otf \
    vendor/nothing/FroggerPro/proprietary/system/fonts/Ndot-57-Aligned.otf:$(TARGET_COPY_OUT_PRODUCT)/fonts/Ndot-57-Aligned.otf \
    vendor/nothing/FroggerPro/proprietary/system/fonts/NDot55Caps.otf:$(TARGET_COPY_OUT_PRODUCT)/fonts/NDot55Caps.otf \
    vendor/nothing/FroggerPro/proprietary/system/fonts/NDot57Caps.otf:$(TARGET_COPY_OUT_PRODUCT)/fonts/NDot57Caps.otf \
    vendor/nothing/FroggerPro/proprietary/system/fonts/Ndot77JPExtended.ttf:$(TARGET_COPY_OUT_PRODUCT)/fonts/Ndot77JPExtended.ttf
