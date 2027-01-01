# v6.0 — LivePhoto Unlock

The module now covers the whole camera family: extra modes, longer exposure,
higher ISO and 4K 120fps video.

## What's new in v6.0

- **In-app settings screen** — open **LivePhoto Unlock** from the app drawer to see every
  unlocked feature as a toggle. All features are on by default; switch one off and the
  camera app returns to its stock behaviour after a restart.

## What's new since v4.9

- **Street (Cadde) card is back** — it was briefly hidden by mistake; the real culprit was a different button style, now fixed. The street mode is visible in the family again.
- **Moon (AY) card removed** — this device has no lunar native library; opening it crashed, so the card is kept off.

- **4K 120fps video** — the 120fps option in the video tab is no longer greyed
  out once 4K is selected; real 3840x2160 @ 120fps recording verified.
- **Every hidden camera card** — sunset, cartoon, monochrome, art camera, star
  burst, smart vision, moon, freeze frame, Hitchcock, vlog, trajectory, zoom
  blur, video night, multi camera and the rest of the family are now visible.
- **Extra camera switches** — HDR variants, noise reduction, watermarks, selfie
  preview torch and the other feature toggles are enabled.
- **Wildcard guards** — several fixes so the newly exposed features can't crash
  the camera.

## Kept from v4.9

- **Pro ISO** — manual ISO ladder up to 80.000.
- **Night mode** — the separate night shooting mode card.
- **Long exposure** — the long exposure mode with its own seconds slider.
- **Selfie flash colour picker** — any colour for the front flash.
- **Selfie video flash** — full screen white flash.
- **Live Photo** — camera and full-size mode.

## Removed on purpose

- **Moon (AY) card** — no lunar native library on this device.
- **Super anti-shake button style** — the popup variant of the stabilisation
  button crashes on click, so the normal switch style is kept.

## Notes

- Only the camera app is affected. Runtime only, nothing on disk.
- Some modes may still show a black preview if the hardware does not provide a
  profile for them; they are safe to ignore or hide from the family editor.
- Signed with a different key than v1.x — if the install is refused, uninstall
  the old module first.

## Install

1. Install the APK.
2. Enable the module in LSPosed, scope: `com.android.camera`.
3. Restart the camera app.

## Tested on

RedMagic 11 Pro (NX809J), Android 16, Magisk + Zygisk + LSPosed Vector.

**Author:** Clenix / Kahraman · [github.com/KahramanEdit](https://github.com/KahramanEdit)
**Disclaimer:** Use at your own risk. Developer accepts NO responsibility for damages.
