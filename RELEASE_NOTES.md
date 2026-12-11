# v1.0 - Pre-loading as you wish: LivePhoto Unlock

**First public release of the LSPosed module that unlocks the hidden Live Photo ("Dinamik Görüntü") feature in the REDMAGIC stock camera.**

## What's included
- LSPosed (Vector) module, Xposed API 82 entry point.
- Forces hasLivePhoto(), hasLivePhotoInFullSizeMode() and hasLivePhotoPrettyMutex() to true in cn.nubia.camera.nubiacameraconfig.Config.
- Recommended scope: com.android.camera only.

## Verified
- Banner "Dinamik görüntü açık" shown, Live Photo capture and playback working.
- No APK / native / filesystem changes. Disable the module in LSPosed to revert.

## Install
1. Install the APK, enable it in LSPosed.
2. Scope: com.android.camera only.
3. Force-stop the camera or reboot, then open Photo mode.

## Tested on
RedMagic 11 Pro (NX809J), Android 16, Magisk + Zygisk + LSPosed Vector 2.2.x

**Author:** Clenix / Kahraman · [github.com/KahramanEdit](https://github.com/KahramanEdit)
**Disclaimer:** Use at your own risk. Developer accepts NO responsibility for damages.
