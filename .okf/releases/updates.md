---
type: Architecture
title: "How the app updates itself"
description: "Sparkle with signed updates and a signed list of versions, only in released builds."
tags: [release, sparkle, security]
status: stable
generated: { by: claude-code/claude-opus-5-6, at: 2027-01-01T19:47:49Z }
sources:
  - id: updates
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/updates.blood
    title: src/updates.blood
  - id: bundle-sh
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/scripts/bundle.sh
    title: scripts/bundle.sh
  - id: sparkle-sh
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/scripts/sparkle.sh
    title: scripts/sparkle.sh
---

# Overview

Released builds carry [Sparkle](https://sparkle-project.org), loaded at run time.[^updates] A build without `BLOODSCREEN_FEED` has no updater, so a build from source never asks anyone.[^bundle-sh] The Sparkle version is pinned together with its checksum.[^sparkle-sh]

The app looks at `https://danielgtmn.github.io/BloodScreen/appcast.xml`. That address is in every installed app and has to keep working.

# What is refused

| Changed | Refused because |
|---|---|
| The archive, or a small update | Its signature no longer fits |
| The list of versions, even only its text | `SURequireSignedFeed` |
| Anything signed with another key | The public key is built into the app |

All three were tried, and the installed version stayed as it was. So did an update from 1.0.0 to 1.0.1 on one Mac. An update between two public versions has not happened yet.

# The key

**Without the private key no installed app accepts another update.** It needs a backup outside GitHub, where secrets can't be read back.

[^updates]: src/updates.blood
[^bundle-sh]: scripts/bundle.sh
[^sparkle-sh]: scripts/sparkle.sh
