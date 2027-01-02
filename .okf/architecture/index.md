# Architecture

* [How BloodScreen is put together](overview.md) - The modules, what each is for, and the rules that hold across them.
* [The panel and how it keeps state](panel.md) - The panel is rebuilt rather than updated, and its state lives in fields of Objective-C objects.
* [Controlling external monitors](monitor-control.md) - DDC/CI over I2C: the timing monitors need, how the right one is found, and why it runs on a queue.
* [Dimming and extra brightness](dimming-and-extra-brightness.md) - Both are windows over the picture; changing the gamma table does not work for extra brightness.
* [Sharper text on monitors without sharp sizes](sharper-text.md) - An in-memory display drawn twice as finely is mirrored to the monitor; the order of steps matters.
* [Keeping the Mac awake](keep-awake.md) - An ordinary hold for idle sleep, and a system-wide switch for the lid that needs a guard.
* [Keys, shortcuts and the one permission](keys.md) - Media keys need Accessibility, own shortcuts need nothing.
