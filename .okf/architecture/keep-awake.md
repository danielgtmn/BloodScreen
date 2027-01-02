---
type: Architecture
title: "Keeping the Mac awake"
description: "An ordinary hold for idle sleep, and a system-wide switch for the lid that needs a guard."
tags: [architecture, power, sleep]
status: stable
generated: { by: claude-code/claude-opus-5-6, at: 2027-01-02T12:30:00Z }
sources:
  - id: awake
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/awake.blood
    title: src/awake.blood
  - id: xnu
    resource: https://github.com/apple-oss-distributions/xnu/blob/main/iokit/Kernel/RootDomainUserClient.cpp
    title: RootDomainUserClient.cpp in Apple's kernel sources
---

# Two kinds of sleep

| | Idle sleep | Closing the lid |
|---|---|---|
| Stopped by | A `PreventUserIdleSystemSleep` assertion | `kPMSetClamshellSleepState`, command 12 of `IOPMrootDomain` |
| Ends with the app | Yes, macOS sees to it | No. It holds for the whole system until taken back or restarted |
| Needs a password | No | No, the kernel asks for no privilege[^xnu] |

The display may still turn off. An assertion alone does not stop a Mac from sleeping when the lid closes. `pmset disablesleep` would, but needs administrator rights and survives a restart, so the app does not use it.

# The guard

Because the lid switch outlives the app, the app starts its own program a second time with the word `guard`.[^awake] That copy waits until its parent is gone, however that happened, and gives the lid back. It ignores the signals macOS sends at logout, so the app ends it with signal 9 after giving the lid back itself.

The order matters: guard, then the note `lid_held` in the user's defaults, then the switch. If app and guard both die, the next start finds the note and clears up.

The switch has no owner. Another app using it can be switched off by this one, and the other way round. `AppleClamshellCausesSleep` in the registry is only updated when the lid or power changes, so it can't tell whether the switch is on.

# When it ends by itself

Every 15 seconds `tend` looks at the time, the battery and the heat, and sets the lid switch again, as macOS can forget it when the charger comes or goes.

- At 10 % on battery.
- At the heat macOS calls "serious", if the lid option is on: the Mac may be in a bag.

Whether it is on is not saved. After a restart the Mac sleeps as usual. The duration last picked is, as `awake_choice`, and the switch uses it.

# In the panel

It has a card of its own, as it concerns the Mac and not a display. Picking a duration also turns it on. After a click on the switch the panel is rebuilt 0.3 seconds later, so that the switch can finish sliding.

[^awake]: src/awake.blood
[^xnu]: RootDomainUserClient.cpp
