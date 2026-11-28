# JuneOS product for the OnePlus 8 (instantnoodle).
# The product source is intended to be available at vendor/juneos/products.

$(call inherit-product, device/oneplus/instantnoodle/lineage_instantnoodle.mk)
$(call inherit-product, vendor/juneos/products/config/juneos_defaults.mk)

PRODUCT_NAME := juneos_instantnoodle
PRODUCT_DEVICE := instantnoodle
PRODUCT_BRAND := JuneOS
PRODUCT_MODEL := OnePlus 8
PRODUCT_MANUFACTURER := OnePlus
