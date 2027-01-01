---
type: Playbook
title: "Building, testing and trying things out"
description: "The commands, and how to look at states that are hard to reach."
tags: [development, testing]
status: stable
generated: { by: claude-code/claude-opus-5-6, at: 2027-01-01T19:47:49Z }
sources:
  - id: main
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/main.blood
    title: src/main.blood
  - id: bundle-sh
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/scripts/bundle.sh
    title: scripts/bundle.sh
  - id: check-yml
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/.github/workflows/check.yml
    title: .github/workflows/check.yml
---

# Build and check

```sh
blood check
blood lint
blood test
scripts/bundle.sh && open build/BloodScreen.app
```

GitHub runs the same for every pull request. `scripts/bundle.sh` signs with an Apple Development certificate if there is one, so that macOS keeps the permission for the keys.

# States that are hard to reach

Pass words with `open -n build/BloodScreen.app --args …`.[^main]

| Words | Shows |
|---|---|
| `demo 4` | The panel with 1 to 5 made-up displays. Nothing reaches a real one. |
| `demo 4 dark` | The same in the dark look |
| `welcome` | The first launch again |

`defaults delete org.bloodscreen.BloodScreen` brings a real first launch back. It also forgets the user's settings.

The program also works in a terminal: `list`, `modes`, `mode`, `get` and `set` act on real displays.

# What tests can't tell

Unit tests cover the pure parts. Anything that touches a display has to be tried:

- Read a level, change it, read it back, and restore it.
- Try resolutions on a virtual display first. Two of them also show what plugging in does.
- To judge extra brightness, capture with a half-float pixel format. Others cut at white and show nothing.

[^main]: src/main.blood
