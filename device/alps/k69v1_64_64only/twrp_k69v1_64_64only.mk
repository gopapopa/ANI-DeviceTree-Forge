# Inherit from common AOSP/TWRP configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/compression.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/alps/k69v1_64_64only/device.mk)

PRODUCT_DEVICE := k69v1_64_64only
PRODUCT_NAME := twrp_k69v1_64_64only
PRODUCT_BRAND := HONOR
PRODUCT_MODEL := NLA-LX2P
PRODUCT_MANUFACTURER := alps

BUILD_FINGERPRINT := Honor/magic/magic:15/AP3A.240905.015.A2/eng.root.00000000.000000:user/release-keys
