# media_profiles_froggerpro.xml = vendor profile + camera0 2160p@60 + camera1 1080p@60 (vendor file declares 60 fps for cams 2/3/4 only; cam1 tops out below 4K).
# Own filename required: a copy rule for media_profiles_kera_v1.xml collides with the vendor module (overriding commands).
PRODUCT_COPY_FILES += \
    device/nothing/FroggerPro/media/media_profiles_froggerpro.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles_froggerpro.xml
