# Vendor task_profiles overlay adds only NtCamAlgoCapacity: the stock Nothing camera rc requests it and the AOSP DB lacks it.
# Vendor file layers over the system DB; anything not named keeps its AOSP definition.
PRODUCT_COPY_FILES += \
    device/nothing/FroggerPro/task_profiles/task_profiles.json:$(TARGET_COPY_OUT_VENDOR)/etc/task_profiles.json
