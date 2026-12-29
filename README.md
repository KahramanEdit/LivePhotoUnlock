<div align="center">

# 📸 LivePhoto Unlock — Live Photo for the REDMAGIC stock camera

**LSPosed module that unlocks Nubia's hidden "Dinamik Görüntü" (Live Photo) feature in the REDMAGIC stock camera.**

[![Type](https://img.shields.io/badge/Type-LSPosed%20Module-orange?style=for-the-badge)](#)
[![Android](https://img.shields.io/badge/Android-16-3DDC84?style=for-the-badge&logo=android&logoColor=white)](#)
[![Device](https://img.shields.io/badge/Tested%20On-RedMagic%2011%20Pro-1428A0?style=for-the-badge)](#)
[![Author](https://img.shields.io/badge/By-Clenix%20%2F%20Kahraman-111827?style=for-the-badge)](https://github.com/KahramanEdit)

</div>

> **⚠️ Notice:** Unofficial / community project. Not endorsed by ZTE, Nubia or REDMAGIC.

---

## 📌 Overview
The REDMAGIC camera contains a Live Photo feature that is gated by a runtime config
flag, so the option never appears. This module forces that flag on, only inside the
camera process. No APK, system file or native library is modified.

## 🎯 Why This Exists
* **Gated feature:** The code ships in the camera APK but the config map disables it.
* **No official toggle:** The UI never exposes the switch.
* **Reversible:** Disable the module in LSPosed and restart the camera.

## ⚙️ How It Works
The camera app reads its feature switches from a runtime config object. This module
intercepts that feature check inside the camera process only and reports the Live Photo
switches as enabled.

* LSPosed (Vector) module, Xposed API 82 entry point.
* Scope limited to the stock camera package.
* Nothing is written to disk or to the APK.

## ✨ Key Changes Summary
| Component | Stock | This Project |
|---|---|---|
| Live Photo toggle | Hidden | Visible |
| Feature flags | Config-map lookup | Forced on |
| APK / native / filesystem | - | Not modified |

## ✅ Verification
Tested by the author on RedMagic 11 Pro (NX809J), Android 16:

* Module recognised by LSPosed, scope applied, module log shows it is active.
* "Dinamik görüntü açık" banner shown in the viewfinder.
* Live Photo capture and playback confirmed working.

Pretty / Portrait mode has not been tested separately.

## ⚠️ Hardware & Notes
* Only the RedMagic 11 Pro (NX809J) is verified.
* A camera app update may change how the feature gate is read; if the option stops
  appearing, check the LSPosed log for the module's status lines.

## 🚀 Installation
1. Requirements: root, Zygisk, LSPosed (Vector).
2. Install the APK from the Releases page.
3. LSPosed → Modules → enable **LivePhoto Unlock**, scope **com.android.camera** only.
4. Restart the camera:

        su --mount-master -c \
         'am force-stop com.android.camera'

5. Open Camera → Photo mode → look for the banner.

## 🛠️ Build & Patch Context

    Target Device: RedMagic 11 Pro (NX809J)
    Android:       16 / SDK 36
    Source App:    com.android.camera
    Toolchain:     Termux ARM64 · OpenJDK 21
                   · aapt2 · d8 · apksigner
    Xposed API:    82 (legacy)

Source code is not published; prebuilt APKs are attached to the Releases page.

## ⚠️ Disclaimer & No Liability
* **Use at your own risk.** Unofficial community module.
* **Developer accepts NO responsibility** for bricked devices, data loss, warranty
  voids or any other damage.
* Never add anti-cheat games to this module's scope.

**By:** Clenix / Kahraman ([KahramanEdit](https://github.com/KahramanEdit))  
*Built on-device in Termux ARM64*
