<div align="center">

# 📸 LivePhoto Unlock

**LSPosed module that unlocks hidden camera features on REDMAGIC / Nubia stock camera.**

[![Android](https://img.shields.io/badge/Android-16-3DDC84?style=for-the-badge&logo=android&logoColor=white)](#)
[![Device](https://img.shields.io/badge/Tested%20On-RedMagic%2011%20Pro%20(NX809J)-1428A0?style=for-the-badge)](#)
[![Stack](https://img.shields.io/badge/Stack-LSPosed%20%2B%20Xposed-4B0082?style=for-the-badge)](#)
[![Version](https://img.shields.io/badge/Version-6.0-111827?style=for-the-badge)](#)
[![Author](https://img.shields.io/badge/By-Clenix%20%2F%20Kahraman-111827?style=for-the-badge)](https://github.com/KahramanEdit)

</div>

---

## 📌 Overview

The REDMAGIC stock camera ships with several features that never appear in the UI
because they are disabled by a runtime feature map or hidden from the mode list.
This module re-enables them inside the camera process only. No APK, system file,
firmware or native library is modified.

---

## 🔄 Version

```text
v6.0
- Live Photo unlock (camera and full-size mode)
- Selfie video flash + front flash colour picker
- Manual Pro ISO up to 80.000
- Night mode card visible in the camera family
- Long exposure mode card visible in the camera family
- 4K 120fps video option
- All hidden camera mode cards and feature switches enabled
```

---

## 🎯 Why I Built This

* **Gated features:** the code is already inside the camera app, the switches are not.
* **No official toggle:** nothing in the settings exposes them.
* **Reversible:** disable the module in LSPosed and restart the camera.

---

## ⚙️ How It Works

All changes are done at runtime, inside the camera process.

| Feature | Stock behaviour | With this module |
|---|---|---|
| Live Photo | Hidden | Visible in photo mode |
| Selfie video flash | Missing on front camera | Toggle available |
| Front flash colour | Fixed white | Colour picker with R/G/B sliders |
| Pro ISO | Capped at 25.600 | Up to 80.000 |
| Night mode | Card hidden | Card visible |
| Long exposure | Card hidden | Card visible |
| 4K 120fps video | Option greyed out | Selectable, real 120fps |
| Hidden camera cards | Not listed | Listed in the camera family |
| Street mode | Card hidden | Card visible |

* LSPosed (Vector) module, Xposed API 82 entry point.
* Scope limited to the stock camera package.
* Nothing is written to disk or to the APK.

---

## 🎛️ In-app settings

The module ships its own settings screen (launcher icon **LivePhoto Unlock**).
Every unlocked feature has a toggle; all are **on by default**. Turn one off and the
camera app falls back to its stock behaviour on the next launch.

---

## ✨ Key Features

* **Live Photo** — the hidden "Dinamik Görüntü" toggle and capture.
* **Selfie flash** — front video flash, fully white and full screen.
* **Flash colour** — pick any colour for the front flash.
* **Pro ISO** — extended ISO ladder for manual night shots.
* **Night mode** — the separate night shooting mode from the camera family.
* **Long exposure** — the long exposure mode with its own seconds slider.
* **4K 120fps** — 120fps recording in the video tab.
* **Every hidden card** — the full set of camera family modes and switches.

---

## 🚀 Installation

1. Requirements: root, Zygisk, LSPosed (Vector).
2. Install the APK from the Releases page.
3. LSPosed → Modules → enable **LivePhoto Unlock**, scope **com.android.camera** only.
4. Restart the camera:

        su -c 'killall com.android.camera'

5. Open Camera and check the features.

---

## 📂 Repository Structure

```text
LivePhotoUnlock/
├── app/src/main/
│   ├── AndroidManifest.xml
│   └── res/values/arrays.xml
├── LICENSE
├── README.md
└── RELEASE_NOTES.md
```

Source code is not published; prebuilt APKs are attached to the Releases page.

---

## 🛠️ Context

```text
Device      : RedMagic 11 Pro (NX809J)
Android     : 16 / SDK 36
Root        : Magisk + Zygisk + LSPosed Vector
Toolchain   : Termux ARM64 · OpenJDK 21 · aapt2 · d8 · apksigner
Xposed API  : 82
Scope       : com.android.camera
```

---

## ⚠️ Disclaimer & No Liability

**Use at your own risk.** Unofficial community module.

The developer accepts **NO responsibility** for bricked devices, bootloops, broken
system apps, lost data, voided warranties, bans in anti-cheat games, or any other
consequences.

* Features are experimental and may break after a camera app update.
* Always keep a way to disable the module ready — turn it off in LSPosed and
  restart the camera app.
* Never add games or anti-cheat apps to this module's scope.

---

**Author:** Clenix / Kahraman ([KahramanEdit](https://github.com/KahramanEdit))
*Built on-device in Termux ARM64*
**Repository:** [KahramanEdit/LivePhotoUnlock](https://github.com/KahramanEdit/LivePhotoUnlock)
