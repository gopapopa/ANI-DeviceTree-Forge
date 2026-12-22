# ANI-DeviceTree-Forge — Recovery Tree Report (`alps/k69v1_64_64only`)

| Property | Value |
| :--- | :--- |
| **Device** | HONOR NLA-LX2P (`k69v1_64_64only`) |
| **Vendor / Platform** | `alps` / `mt6768` |
| **Android / API** | Android 15 (SDK 35, Shipping API 35) |
| **Kernel** | `6.6.118-android15-8-g21be90ecfb5e-ab15480137-4k` (GKI) |
| **Partition Layout** | Virtual A/B / Dynamic (`super`) |
| **Recovery Flavor** | `aera` (`twrp_k69v1_64_64only`) |
| **Build Target** | `vendorbootimage` |
| **Display** | `720x1600` (`portrait_hdpi`) |
| **Generator Engine** | `ANI Built-in Skeleton + Live Patcher` |
| **Bundled GKI `.ko` Modules** | `55` |

## Safety & Testing Instructions

> **ALWAYS test with `fastboot boot` before permanently flashing!**

```bash
# 1. Boot temporarily without modifying any partition (safe!)
fastboot boot vendorboot.img
```

- **Target Scope:** Boot + Touch + ADB + USB-OTG/SD + Flashing.
- **FBE `/data` Decryption:** Stock `fileencryption=` flags were preserved as comments inside `recovery/root/system/etc/recovery.fstab`. Adding full Android 13–16+ Keymint/Gatekeeper FBE decryption requires matching vendor crypto HAL blobs and is intentionally left as an optional manual post-bringup step so the recovery boots reliably first.
- **GKI `vendor_boot` Caution:** On Android 12–16+ devices where recovery lives inside `vendor_boot`, **never** flash an untested image directly over `vendor_boot_a`/`vendor_boot_b` without keeping a backup of your stock `vendor_boot.img` (already saved inside your ANI dump!).

## Bundled Kernel Modules (`recovery/root/vendor/lib/modules/`)

- `btif_drv.ko`
- `card_tray_gpio_detect.ko`
- `ccci_util_lib.ko`
- `combine_key.ko`
- `conn_md_drv.ko`
- `driver_brige.ko`
- `gz_trusty_mod.ko`
- `hn_pmic_dmd.ko`
- `libarc4.ko`
- `logger.ko`
- `mtk_battery_oc_throttling.ko`
- `mtk_dynamic_loading_throttling.ko`
- `mtk_ioctl_touch_boost.ko`
- `mtk_low_battery_throttling.ko`
- `mtk_mdpm_v1.ko`
- `mtk-pwm.ko`
- `rfkill.ko`
- `rps_perf.ko`
- `sspm_v1.ko`
- `usbmon.ko`
- `ccci_auxadc.ko`
- `gz_ipc_mod.ko`
- `dsm_core.ko`
- `honor_camera_utils.ko`
- `touch_boost.ko`
- `connadp.ko`
- `mtk_pbm.ko`
- `cfg80211.ko`
- `ccmni.ko`
- `mtk_u_ether.ko`
- `mtk-dvfsrc-helper.ko`
- `gz_tz_system.ko`
- `btdsm.ko`
- `fingerprint.ko`
- `flashlight.ko`
- `mac80211.ko`
- `ccci_md_all.ko`
- `mtk_usb_f_rndis.ko`
- `musb_boost.ko`
- `cmdq-sec-drv.ko`
- `iommu_gz.ko`
- `wmt_drv.ko`
- `flashlights-as6585.ko`
- `flashlights-aw36410.ko`
- `flashlights-et93010.ko`
- `flashlights-sgm3785.ko`
- `flashlights-sgm37863.ko`
- `c2k_usb.ko`
- `trusted_mem.ko`
- `wmt_chrdev_wifi.ko`
- `c2k_usb_f_via_atc.ko`
- `c2k_usb_f_via_ets.ko`
- `mtk_sec_heap.ko`
- `wlan_drv_gen4m_6768.ko`
- `mtk_disp_sec.ko`
