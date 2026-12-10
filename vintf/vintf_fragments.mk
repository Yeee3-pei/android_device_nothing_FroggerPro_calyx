# DEVICE_MANIFEST_FILE only (PRODUCT_COPY_FILES rejected for VINTF, Makefile:148).
# A fragment repeating an fqname already in the merged manifest fails assemble_vintf (Conflicting FqInstance) — check the merged manifest before adding.
DEVICE_MANIFEST_FILE += \
    vendor/nothing/FroggerPro/etc/vintf/manifest/android.hardware.sensors.froggerpro-multihal.xml \
    vendor/nothing/FroggerPro/etc/vintf/manifest/vendor.noth.hardware.camera-service.xml \
    vendor/nothing/FroggerPro/etc/vintf/manifest/vendor.noth.hardware.stability-service.xml \
    vendor/nothing/FroggerPro/etc/vintf/manifest/com.nothing.camera.postproc-impl.xml
