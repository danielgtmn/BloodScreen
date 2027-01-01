---
type: Architecture
title: "Keys, shortcuts and the one permission"
description: "Media keys need Accessibility, own shortcuts need nothing."
tags: [architecture, input, permissions]
status: stable
generated: { by: claude-code/claude-opus-5-6, at: 2027-01-01T19:47:49Z }
sources:
  - id: keys
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/keys.blood
    title: src/keys.blood
  - id: shortcuts
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/shortcuts.blood
    title: src/shortcuts.blood
  - id: keypage
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/keypage.blood
    title: src/keypage.blood
---

# Overview

| | Keyboard's own keys | User's shortcuts |
|---|---|---|
| Through | An event tap for system events[^keys] | `RegisterEventHotKey`[^shortcuts] |
| Permission | Accessibility | None |
| Brightness acts on | The display under the pointer, except Apple's | The display under the pointer, including Apple's |
| Volume acts on | The monitor playing the sound | The same, else the one under the pointer |

Apple displays are left to macOS for the keyboard's own keys. Steps are 6 %. At 0 the brightness keys go on into dimming in steps of 10, and come out of it first on the way back.

# The permission

- Accessibility is the only permission the app asks for, on the second page of the first launch, and only after a click on "Allow…".
- macOS tells nobody when it is given, so the app looks once a second while it waits.
- macOS ties it to the code signature. Changing the signing certificate means it has to be given again.

# Known gaps

- Holding an own shortcut does not repeat it.
- The volume keys were not tested with a monitor playing the sound.

[^keys]: src/keys.blood
[^shortcuts]: src/shortcuts.blood
