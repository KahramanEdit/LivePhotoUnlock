# v4.9 — LivePhoto Unlock

A big update over v1.3: the module now goes well beyond Live Photo.

## What's new since v1.3

- **Pro ISO** — the manual ISO ladder is extended up to 80.000.
- **Night mode** — the separate night shooting mode is now visible in the camera family.
- **Long exposure** — the long exposure mode (with its own seconds slider) is now
  visible in the camera family.
- **Selfie flash colour picker** — pick any colour for the front flash, right next
  to the flash button.
- **Selfie video flash** — full screen white flash, toggles cleanly on and off.
- **Live Photo** — still unlocked, camera and full-size mode.

## Fixed

- Long exposure is done through the dedicated long exposure mode instead of the
  night mode; the night mode keeps its automatic exposure and no longer stalls
  while saving.
- Front flash button state no longer sticks after pressing.

## Notes

- Only the camera app is affected. Everything is runtime, nothing on disk.
- If a camera app update changes the internals, some features may silently stop
  working; check the module log.
- The APK is signed with a different key than v1.x — if the install is refused,
  uninstall the old module first.

## Install

1. Install the APK.
2. Enable the module in LSPosed, scope: `com.android.camera`.
3. Restart the camera app.

## Tested on

RedMagic 11 Pro (NX809J), Android 16, Magisk + Zygisk + LSPosed Vector.

**Author:** Clenix / Kahraman · [github.com/KahramanEdit](https://github.com/KahramanEdit)
**Disclaimer:** Use at your own risk. Developer accepts NO responsibility for damages.
