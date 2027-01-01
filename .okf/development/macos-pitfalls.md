---
type: Reference
title: "macOS behaviour that cost time"
description: "Things that fail silently or look right, found while building BloodScreen."
tags: [macos, pitfalls, debugging]
status: stable
generated: { by: claude-code/claude-opus-5-6, at: 2027-01-01T19:47:49Z }
stale_after: 2027-10-01
sources:
  - id: commits
    resource: https://github.com/danielgtmn/BloodScreen/commits/main
    title: https://github.com/danielgtmn/BloodScreen/commits/main
  - id: keys
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/keys.blood
    title: src/keys.blood
  - id: menubar
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/menubar.blood
    title: src/menubar.blood
---

# Overview

Found on macOS 27 with an M4 Max. Check again before relying on one after a macOS update.

| What happens | Why | What to do |
|---|---|---|
| The menu bar icon never appears | The program runs outside an app bundle | Always start through `build/BloodScreen.app` |
| The icon is missing on a MacBook's own screen | Too many icons beside the camera | Opening the app again shows its window |
| An event tap is made but never called, then switched off | `kCFRunLoopCommonModes` is compared by address, so an equal string does nothing | Add the source to the default and the event tracking mode |
| A second click on the icon reopens the panel | The panel closes on press, the action runs on release | Act on press |
| Dark text on a dark panel | A popover takes its look from the menu bar | Set its appearance to the app's |
| Names and brightness lag after plugging in | macOS announces several changes | Ask once per display, see [monitor control](/architecture/monitor-control.md) |
| A window jumps away during a resolution change | macOS moves windows about | Place it again once displays are at rest |
| A kept resolution is gone after logging out | It was set for the session | Set it again, permanently, once kept |
| `CGVirtualDisplay` refuses a second display | Same vendor, product and serial number | Give each its own serial number |

# Signing

Apple only notarises apps with the hardened runtime. Everything the app does works with it.
