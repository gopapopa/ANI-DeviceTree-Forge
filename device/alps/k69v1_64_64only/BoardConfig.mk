DEVICE_PATH := device/alps/k69v1_64_64only

# Minimal manifest compatibility
ALLOW_MISSING_DEPENDENCIES := true
BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := generic


# Platform & Bootloader
TARGET_BOARD_PLATFORM := mt6768
TARGET_BOOTLOADER_BOARD_NAME := NLA
TARGET_NO_BOOTLOADER := true

# Kernel & Boot Image Header
BOARD_KERNEL_PAGESIZE := 4096
BOARD_BOOT_HEADER_VERSION := 4
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)
TARGET_NO_KERNEL := true
BOARD_KERNEL_CMDLINE := bootopt=64S3,32N2,64N2 unmovable_isolate1=2:256M,3:312M,4:348M buildvariant=user
TARGET_PREBUILT_DTB := $(DEVICE_PATH)/prebuilt/dtb.img
BOARD_MKBOOTIMG_ARGS += --dtb $(TARGET_PREBUILT_DTB)

# Partitions
BOARD_FLASH_BLOCK_SIZE := 262144
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_RAMDISK_USE_LZ4 := true
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 100663296
AB_OTA_UPDATER := true
BOARD_USES_METADATA_PARTITION := true
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
# Dynamic Partitions
BOARD_SUPER_PARTITION_SIZE := 11282677760
BOARD_SUPER_PARTITION_GROUPS := qti_dynamic_partitions
BOARD_QTI_DYNAMIC_PARTITIONS_SIZE := 11278483456
BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST := system product system_ext vendor vendor_dlkm system_dlkm odm_dlkm odm

# Verified Boot
BOARD_AVB_ENABLE := true

# Recovery fstab
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery/root/system/etc/recovery.fstab

# === ANI-DeviceTree-Forge Live Patches ===
TW_THEME := portrait_hdpi
TARGET_SCREEN_WIDTH := 720
TARGET_SCREEN_HEIGHT := 1600
TW_EXTRA_LANGUAGES := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_USE_TOOLBOX := true
TW_INCLUDE_REPACKTOOLS := true
TW_INCLUDE_RESETPROP := true
TW_INCLUDE_FASTBOOTD := true
TW_NO_SCREEN_BLANK := true
TWRP_INCLUDE_LOGCAT := true
TARGET_USES_LOGD := true
PLATFORM_SECURITY_PATCH := 2026-08-01
VENDOR_SECURITY_PATCH := 2026-08-01
TW_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
TW_MAX_BRIGHTNESS := 3866
TW_DEFAULT_BRIGHTNESS := 1933
TW_LOAD_VENDOR_MODULES := "btif_drv.ko card_tray_gpio_detect.ko ccci_util_lib.ko combine_key.ko conn_md_drv.ko driver_brige.ko gz_trusty_mod.ko hn_pmic_dmd.ko libarc4.ko logger.ko mtk_battery_oc_throttling.ko mtk_dynamic_loading_throttling.ko mtk_ioctl_touch_boost.ko mtk_low_battery_throttling.ko mtk_mdpm_v1.ko mtk-pwm.ko rfkill.ko rps_perf.ko sspm_v1.ko usbmon.ko ccci_auxadc.ko gz_ipc_mod.ko dsm_core.ko honor_camera_utils.ko touch_boost.ko connadp.ko mtk_pbm.ko cfg80211.ko ccmni.ko mtk_u_ether.ko mtk-dvfsrc-helper.ko gz_tz_system.ko btdsm.ko fingerprint.ko flashlight.ko mac80211.ko ccci_md_all.ko mtk_usb_f_rndis.ko musb_boost.ko cmdq-sec-drv.ko iommu_gz.ko wmt_drv.ko flashlights-as6585.ko flashlights-aw36410.ko flashlights-et93010.ko flashlights-sgm3785.ko flashlights-sgm37863.ko c2k_usb.ko trusted_mem.ko wmt_chrdev_wifi.ko c2k_usb_f_via_atc.ko c2k_usb_f_via_ets.ko mtk_sec_heap.ko wlan_drv_gen4m_6768.ko mtk_disp_sec.ko"
AB_OTA_UPDATER := true
ENABLE_VIRTUAL_AB := true

# AERA Recovery Project (aera-16.0 / Android 16 bp2a) Flags
include $(DEVICE_PATH)/aera_k69v1_64_64only.mk
ALLOW_MISSING_DEPENDENCIES := true
BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true
BUILD_BROKEN_PLUGIN_VALIDATION := soong-libaosprecovery_defaults soong-libguitwrp_defaults soong-libminuitwrp_defaults soong-vold_defaults
# Ensure libincfs.so, libnativewindow.so & secureclock-V1-ndk.so are always relinked into recovery
AERA_RECOVERY_ADDITIONAL_RELINK_LIBRARY_FILES += $(TARGET_OUT_SHARED_LIBRARIES)/libincfs.so
AERA_RECOVERY_ADDITIONAL_RELINK_LIBRARY_FILES += $(TARGET_OUT_SHARED_LIBRARIES)/libnativewindow.so
AERA_RECOVERY_ADDITIONAL_RELINK_LIBRARY_FILES += $(TARGET_OUT_SHARED_LIBRARIES)/android.hardware.security.secureclock-V1-ndk.so
AERA_THEME := portrait_hdpi
AERA_UI_ADAPTIVE_RESOLUTION := true
AERA_FRAMERATE := 120
AERA_INCLUDE_REPACKTOOLS := true
AERA_INCLUDE_RESETPROP := true
AERA_INCLUDE_LIBRESETPROP := true
AERA_INCLUDE_LPDUMP := true
AERA_INCLUDE_LPTOOLS := true
AERA_INCLUDE_FASTBOOTD := true
AERA_INCLUDE_LOGCAT := true
AERA_INCLUDE_7ZA := true
AERA_INCLUDE_ZSTD := true
AERA_NO_SCREEN_BLANK := true
AERA_USE_DMCTL := true
AERA_SKIP_ADDITIONAL_FSTAB := true
# Prevent anti-rollback mismatch on Android 16/17 vendor partitions (OnePlus 15 AERA parity)
PLATFORM_VERSION := 99.87.36
PLATFORM_VERSION_LAST_STABLE := $(PLATFORM_VERSION)
PLATFORM_SECURITY_PATCH := 2099-12-31
VENDOR_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)
BOOT_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)
# Stability & clean runtime parity with official OnePlus 15 (infiniti) AERA port
AERA_EXCLUDE_APEX := true
AERA_USE_SERIALNO_PROPERTY_FOR_DEVICE_ID := true
AERA_USE_TOOLBOX := true
AERA_INPUT_BLACKLIST := "hbtp_vm"
RECOVERY_SDCARD_ON_DATA := true
AERA_ENABLE_FS_COMPRESSION := true
AERA_COPY_RUNTIME_TO_RAM := 1
AERA_NO_RELOAD_AFTER_DECRYPTION := 1
# FBE /data Decryption (opt-in via --enable-fbe)
BOARD_USES_METADATA_PARTITION := true
AERA_INCLUDE_CRYPTO := true
AERA_INCLUDE_CRYPTO_FBE := true
AERA_INCLUDE_FBE_METADATA_DECRYPT := true
AERA_USE_FSCRYPT_POLICY := 2
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_INCLUDE_FBE_METADATA_DECRYPT := true
TW_USE_FSCRYPT_POLICY := 2
# Use device ConfigFS init.recovery.usb.rc instead of legacy android_usb default
AERA_EXCLUDE_DEFAULT_USB_INIT := true
TW_EXCLUDE_DEFAULT_USB_INIT := true
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_RAMDISK_USE_LZ4 := true
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
AERA_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
AERA_MAX_BRIGHTNESS := 3866
AERA_DEFAULT_BRIGHTNESS := 1933
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor
AERA_LOAD_VENDOR_MODULES := "btif_drv.ko card_tray_gpio_detect.ko ccci_util_lib.ko combine_key.ko conn_md_drv.ko driver_brige.ko gz_trusty_mod.ko hn_pmic_dmd.ko libarc4.ko logger.ko mtk_battery_oc_throttling.ko mtk_dynamic_loading_throttling.ko mtk_ioctl_touch_boost.ko mtk_low_battery_throttling.ko mtk_mdpm_v1.ko mtk-pwm.ko rfkill.ko rps_perf.ko sspm_v1.ko usbmon.ko ccci_auxadc.ko gz_ipc_mod.ko dsm_core.ko honor_camera_utils.ko touch_boost.ko connadp.ko mtk_pbm.ko cfg80211.ko ccmni.ko mtk_u_ether.ko mtk-dvfsrc-helper.ko gz_tz_system.ko btdsm.ko fingerprint.ko flashlight.ko mac80211.ko ccci_md_all.ko mtk_usb_f_rndis.ko musb_boost.ko cmdq-sec-drv.ko iommu_gz.ko wmt_drv.ko flashlights-as6585.ko flashlights-aw36410.ko flashlights-et93010.ko flashlights-sgm3785.ko flashlights-sgm37863.ko c2k_usb.ko trusted_mem.ko wmt_chrdev_wifi.ko c2k_usb_f_via_atc.ko c2k_usb_f_via_ets.ko mtk_sec_heap.ko wlan_drv_gen4m_6768.ko mtk_disp_sec.ko"
AERA_LOAD_VENDOR_MODULES_EXCLUDE_GKI := true
