---
type: Architecture
title: "Dimming and extra brightness"
description: "Both are windows over the picture; changing the gamma table does not work for extra brightness."
tags: [architecture, xdr, hdr]
status: stable
generated: { by: claude-code/claude-opus-5-6, at: 2027-01-01T19:47:49Z }
sources:
  - id: veil
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/veil.blood
    title: src/veil.blood
---

# Overview

Either effect is a window over the whole display that ignores the mouse, is on every space and is left out of screenshots.[^veil] It ends with the app, so it can't get stuck.

| | Dimming | Extra brightness |
|---|---|---|
| How | A black window, let through in part | A Metal layer that multiplies the picture |
| Limit | 15 % of the picture stays | 1.6 times, and never more than the display has room for |
| Window level | 999 | 998 |

# Why not the gamma table

Scaling the gamma table works for dimming, but macOS 27 cuts values at 1.0. Multiplied by 1.4, the table reached 1.0 at sample 731 of 1024: that flattens highlights instead of brightening them.

The Metal layer uses half-float pixels, an extended linear colour space and `multiplyBlendMode`. Measured over a white test window, a factor of 1.5 gave 1.50 times normal white.

# Room

`maximumExtendedDynamicRangeColorComponentValue` rises within a second or two once bright content is shown, and falls when the display gets warm. A timer follows it twice a second while the effect is in use. A display counts as able if its *potential* value is at least 2.

# What is kept

Dimming is saved for each display in the user's defaults, by the same key as the other choices per display. It comes back when the display is reconnected and when the app starts. A dark start is acceptable because 15 % of the picture always stays and quitting ends the effect.

A display that leaves has its level dropped, not set to 0: an unknown level marks it as new when it returns, and `redim` puts the saved one back. The setting for this is on by default and stored inverted, as `forget_dimming`. While it is off, a saved value is cleared as soon as its display turns up, so turning it on later brings back nothing old.

Extra brightness is not saved. It uses more power and warms the display, so it is always switched on by hand.

[^veil]: src/veil.blood
