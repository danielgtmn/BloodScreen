---
type: Architecture
title: "Sharper text on monitors without sharp sizes"
description: "An in-memory display drawn twice as finely is mirrored to the monitor; the order of steps matters."
tags: [architecture, hidpi, resolution]
status: stable
generated: { by: claude-code/claude-opus-5-6, at: 2027-01-01T19:47:49Z }
sources:
  - id: sharp
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/sharp.blood
    title: src/sharp.blood
  - id: display
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/display.blood
    title: src/display.blood
---

# Overview

macOS offers a 3440 x 1440 monitor sharp text only at 1720 x 720. BloodScreen creates a `CGVirtualDisplay` with twice the pixels and lets the monitor mirror it, scaled down.[^sharp]

Sizes are offered at 100, 90, 80, 75, 70 and 60 % of the monitor's width, up to 7680 pixels, and only where macOS has no sharp size of at least 60 % itself.

# Order of steps

1. Remember where every display stands. macOS moves the main display as soon as the new one turns up.
2. Create the display and wait 0.7 s, until macOS knows its modes.
3. Set its mode and start the mirroring, in one configuration.
4. Put every display back in a **second** configuration. Places given together with the mirroring are ignored.[^display]

All of it uses the scope "for this app only", so macOS undoes it when the app ends, even after a crash.

# While it is on

- macOS reports other modes for the mirrored monitor, so its own size and mode are kept aside.
- `NSScreen` lists only the in-memory display. Look displays up with `veil.screen_of`, which follows the mirroring.
- The in-memory displays have vendor 45325 and never appear in lists.
- A size is saved only after the user kept it, and returns on the next start.

[^sharp]: src/sharp.blood
[^display]: src/display.blood
