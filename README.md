# Bramble NetHunter Kernel

Custom kernel for the **Google Pixel 4a 5G** (`bramble` / redbull family), built from
Google's **exact stock source** so the vendor ABI stays intact.

## Why

The stock kernel has `CONFIG_MAC80211` disabled, so external USB Wi-Fi adapters cannot enter
monitor mode. This kernel enables the monitor/injection stack and the **Ralink RT5370**
(`148f:5370`) driver, plus USB HID/mass-storage gadget support for NetHunter.

## Base

| | |
|---|---|
| Source | `android-msm-redbull-4.19-android14` (kernel/msm) |
| Commit | `7b0944645172…` — same as the running stock kernel |
| Version | `4.19.278-g7b0944645172-ab10812814` (pinned) |
| Config | live `/proc/config.gz` from the device + `nethunter.fragment` |

## Enabled

- `MAC80211`, `MAC80211_MESH`, `CFG80211_WEXT` (monitor mode / injection)
- `RT2X00` + `RT2800USB` with RT33XX / RT35XX / RT3573 / RT53XX / RT55XX / UNKNOWN
  (covers the RT5370)
- `ATH9K_HTC`, `MT7601U`, `RTL8187`, `RTL8XXXU` (bonus adapters)
- `USB_CONFIGFS_F_HID`, `USB_CONFIGFS_F_MASS_STORAGE` (BadUSB / DriveDroid)
- `BT_HCIUART` + `BT_HCIBTUSB`

## Build

GitHub Actions builds on every push and publishes a rolling release:

- **AnyKernel3 zip**: `AnyKernel3-bramble-nethunter.zip`
- raw `Image`

## Flash

1. Back up your current boot partition (already done: `boot_stock_a.img`).
2. Flash `AnyKernel3-bramble-nethunter.zip` with a kernel manager
   (EX Kernel Manager / Franco Kernel Manager) or TWRP.
3. Reboot.

## Rollback

Flash the stock boot image back:

```bash
# from a root shell, current slot
dd if=/sdcard/Download/boot_stock_a.img of=/dev/block/by-name/boot_a
reboot
```

Or use fastboot from a PC:

```bash
fastboot flash boot boot_stock_a.img
```

## Notes

- The kernel version string is pinned to the stock value so the vendor `.ko` modules
  (Wi-Fi/BT/camera) keep loading.
- `CONFIG_MODULE_SIG` is off in the stock config, so unsigned modules load.
- Only flash after verifying the CI build succeeded.
