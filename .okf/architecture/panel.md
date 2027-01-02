---
type: Architecture
title: "The panel and how it keeps state"
description: "The panel is rebuilt rather than updated, and its state lives in fields of Objective-C objects."
tags: [architecture, ui, appkit]
status: stable
generated: { by: claude-code/claude-opus-5-6, at: 2027-01-01T19:47:49Z }
sources:
  - id: menubar
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/menubar.blood
    title: src/menubar.blood
  - id: ui
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/ui.blood
    title: src/ui.blood
---

# Overview

The panel is an `NSPopover`. Its content is built anew each time it opens, when another display is picked, and when displays come or go.[^menubar] Only levels are changed in place, through `show_level`.

# State

Blood has no mutable globals, and callbacks from AppKit arrive without context. So classes are registered at run time with plain `u64` fields, read and written with `number`/`set_number` and `object`/`set_object`.[^ui] `BloodScreenPanel` is the app's delegate and the target of every control; it lives as long as the app.

A control finds its display through its tag: display id times 1048576, plus a control code, a mode id, or one of these.[^menubar]

| Value | Means |
|---|---|
| 16, 18, 98 | Brightness, contrast, volume (the DDC codes) |
| 200, 201 | Dimming, extra brightness (the app's own) |
| code + 1000 | The number beside a slider |
| 5000, 6000, 7000 | Drawn screen, resolution menu, settings link |
| 500000 + width | A sharp size |

# Look

- Each display is a vessel, filled as high as it is bright. Red is kept for that; everything else uses system colours, so light and dark both work.
- Two layouts: **Desk** draws displays where they stand, **List** shows bars.
- On the desk the panel is as tall as the display with the most controls needs, so that picking another moves nothing. During the tour it is as wide as the list, because one step swaps the layouts under the pointer.
- Buttons are placed by their drawn shape with `place_button`. Before macOS 26 a button's frame is larger than what is drawn.
- Controls take the red from `AccentColor` in `assets/Assets.car`, named in `Info.plist` as `NSAccentColorName`. macOS uses it only while the user's own accent is "Multicolor". The file is built by `scripts/icon.sh` and kept in the repository, as building it needs Xcode.
- The panel opens with remembered levels in about 90 ms. Asking monitors first took about 370 ms. Measured on an M4 Max.
- User-facing text says what something does, never how it is built.

[^menubar]: src/menubar.blood
[^ui]: src/ui.blood
