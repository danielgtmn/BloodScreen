---
type: Architecture
title: "Controlling external monitors"
description: "DDC/CI over I2C: the timing monitors need, how the right one is found, and why it runs on a queue."
tags: [architecture, ddc, hardware]
status: stable
generated: { by: claude-code/claude-opus-5-6, at: 2027-01-01T19:47:49Z }
sources:
  - id: monitor
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/monitor.blood
    title: src/monitor.blood
  - id: ddc
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/ddc.blood
    title: src/ddc.blood
  - id: output
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/output.blood
    title: src/output.blood
  - id: levels
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/src/levels.blood
    title: src/levels.blood
---

# Overview

Brightness, contrast and volume of external monitors go over DDC/CI, through the undocumented `IOAVService` calls in IOKit.[^monitor]

# Timing

- **Every request is sent twice**, 10 ms apart, and the reply read after 50 ms. A Samsung S34C65xU ignores a request sent once and answers every one sent twice, at waits of 50, 100 and 200 ms alike.
- A monitor that missed a request repeats an older answer. `parse_reply` therefore checks the control code as well as the checksum.[^ddc]
- Levels are on the monitor's own scale. That Samsung's brightness goes from 0 to 50, so percentages are rounded.

# Finding the right monitor

Two monitors of one model without serial numbers look the same by EDID. They are told apart by the Mac's video output: the display's `IODisplayLocation` contains a name like `dispext0`, and so does the path of its `DCPAVServiceProxy`.[^output] If no output is known the EDID decides, and only when a single monitor fits. A guess could change the wrong one.

# The queue

One answer takes about 70 ms, so all of it happens on one serial queue.[^levels]

- Jobs and results cross threads as one packed `u64`. Only the main thread touches the tables.
- While a monitor is busy, only the newest value is kept.
- A monitor is asked for its levels at most once at a time. Plugging one in makes macOS announce several changes, and the questions used to pile up.
- A display that has no brightness is recorded as `ABSENT` and gets one from the app, see [dimming](/architecture/dimming-and-extra-brightness.md).

[^monitor]: src/monitor.blood
[^ddc]: src/ddc.blood
[^output]: src/output.blood
[^levels]: src/levels.blood
