# PixelOS 17 product for Meizu 21 Note (m2468, SM8550 kalama)
# Adapted from lineage_m2468.mk (M2468-Dev, lineage-24.0);
# inheritance layout follows 16Back233/device_meizu_m2461 custom_m2461.mk.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(LOCAL_PATH)/device.mk)
$(call inherit-product, vendor/custom/config/common_full_phone.mk)

CUSTOM_BUILD := m2468
PRODUCT_NAME := custom_m2468
PRODUCT_DEVICE := m2468
PRODUCT_BRAND := meizu
PRODUCT_MODEL := Meizu 21 Note
PRODUCT_MANUFACTURER := meizu

PRODUCT_SYSTEM_NAME := Meizu_21Note_CN
PRODUCT_SYSTEM_DEVICE := Meizu21Note

# Stock fingerprint overrides kept from the LineageOS tree (Flyme 12.6 base).
# TODO(build): re-check against the firmware actually on the test device.
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="qssi-user 16 BQ2A.251110.001-BP2A.250605.031.A3 1764665171 release-keys" \
    BuildFingerprint=meizu/Meizu_21Note_CN/Meizu21Note:16/BQ2A.251016.001-BP2A.250605.031.A3/1764665171:user/release-keys \
    DeviceName=$(PRODUCT_SYSTEM_DEVICE) \
    DeviceProduct=$(PRODUCT_SYSTEM_NAME)

PRODUCT_GMS_CLIENTID_BASE := android-meizu
