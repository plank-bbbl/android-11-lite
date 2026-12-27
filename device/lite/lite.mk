# Android 11 Lite product - ONLY Launcher + SystemUI, everything else cut
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_arm64.mk)
PRODUCT_NAME := lite
PRODUCT_DEVICE := lite
PRODUCT_BRAND := Android
PRODUCT_MODEL := Android 11 Lite
PRODUCT_MANUFACTURER := plank-bbbl

# User space + UI: desktop and status bar only
PRODUCT_PACKAGES += \
    Launcher3QuickStep \
    SystemUI

# Everything else removed
PRODUCT_PACKAGES_REMOVE += \
    Settings Phone Contacts Camera2 Gallery2 DeskClock DocumentsUI \
    MusicFX LiveWallpapers WallpaperPicker Email Exchange2 Calendar \
    Browser QuickSearchBox PrintSpooler ManagedProvisioning \
    EasterEgg BasicDreams PhotoTable \
    Dialer MmsService TelephonyProvider \
    FMRadio SoundRecorder Calculator

PRODUCT_PROPERTY_OVERRIDES += \
    ro.config.low_ram=true \
    ro.lmk.low=true \
    dalvik.vm.heapgrowthlimit=128m \
    dalvik.vm.heapsize=256m \
    persist.sys.language=zh \
    persist.sys.country=CN
