---
type: Architecture
title: "How BloodScreen is put together"
description: "The modules, what each is for, and the rules that hold across them."
resource: https://github.com/danielgtmn/BloodScreen/tree/main/src
tags: [architecture, blood]
status: stable
generated: { by: claude-code/claude-opus-5-6, at: 2027-01-01T19:47:49Z }
sources:
  - id: ui
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/ui.blood
    title: src/ui.blood
  - id: native
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/native.blood
    title: src/native.blood
  - id: package
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/package.blood
    title: package.blood
---

# Overview

BloodScreen is a menu bar app for macOS 15+ on Apple Silicon, written in [Blood](https://github.com/anomalyco/blood). There is no Swift, Objective-C or C in it: AppKit, CoreGraphics, IOKit and Metal are called straight from Blood through `extern service` declarations.[^ui][^native]

# Modules

| Module | For |
|---|---|
| `main` | Command line and entry. Without words it is the menu bar app. |
| `menubar` | The icon, the panel in both layouts, the drawn screens. See [panel](/architecture/panel.md). |
| `desk`, `stage` | What the panel knows about each display; where each is drawn. |
| `settings`, `keypage`, `tour`, `pour` | The window, its keys page, the tour, the first-launch animation. |
| `levels`, `monitor`, `ddc`, `output` | Talking to external monitors. See [monitor control](/architecture/monitor-control.md). |
| `backlight` | Brightness of Apple's own displays. |
| `veil` | [Dimming and extra brightness](/architecture/dimming-and-extra-brightness.md). |
| `display`, `confirm`, `sharp` | Resolutions, the 15-second question, [sharper text](/architecture/sharper-text.md). |
| `keys`, `shortcuts` | [Keys and shortcuts](/architecture/keys.md). |
| `awake` | [Keeping the Mac awake](/architecture/keep-awake.md). |
| `updates` | [Updates](/releases/updates.md). |
| `ui`, `native` | Declarations of the system calls, with small helpers. |
| `demo` | Made-up displays for looking at the panel. |

# Rules

- **Pure logic is apart from system calls** and has tests in `*_tests.blood` beside it: packets, layout, steps, packing, animation curves.
- **Every C function, selector and callback must be listed** in `package.blood` under `ffi.symbols`. A missing one refuses the build with "does not admit C symbol".
- **Sources live in `src/`**, because Blood reads everything in the package folder and refuses the symbolic links inside `build/`.
- Namespaces are absolute: `bloodscreen.ui.Ui`, never `ui.Ui`, outside `main`.

[^ui]: src/ui.blood
[^native]: src/native.blood
