# Android 11 Lite product - extremely minimal
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_arm64.mk)
PRODUCT_NAME := lite
PRODUCT_DEVICE := lite
PRODUCT_BRAND := Android
PRODUCT_MODEL := Android 11 Lite
PRODUCT_MANUFACTURER := plank-bbbl
# Only essentials
PRODUCT_PACKAGES += \
    Launcher3QuickStep \
    Settings \
    SystemUI \
    Phone \
    Contacts \
    Camera2 \
    Gallery2 \
    DeskClock \
    DocumentsUI
# Drop heavy stuff
PRODUCT_PACKAGES_REMOVE += \
    MusicFX LiveWallpapers WallpaperPicker \
    Email Exchange2 Calendar \
    Browser QuickSearchBox \
    PrintSpooler ManagedProvisioning \
    EasterEgg BasicDreams PhotoTable
PRODUCT_PROPERTY_OVERRIDES += \
    ro.config.low_ram=true \
    ro.lmk.low=true \
    dalvik.vm.heapgrowthlimit=128m \
    dalvik.vm.heapsize=256m \
    persist.sys.language=zh \
    persist.sys.country=CN
