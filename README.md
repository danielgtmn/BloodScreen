<img src="assets/AppIcon.svg" alt="" width="128">

# BloodScreen

Open-source display control for the macOS menu bar, written in [Blood](https://github.com/anomalyco/blood).
Needs macOS 15 or newer on Apple Silicon.

## What it does

- **Brightness, contrast and volume** of external monitors that support it, and brightness of built-in displays. Displays without a brightness of their own get one from the app.
- **Dimming** below a monitor's minimum.
- **Extra brightness** on XDR displays, beyond their usual maximum. It uses more power and makes the display warmer.
- **Resolutions**, including ones macOS hides. A change goes back after 15 seconds unless you keep it.
- **Sharper text** on monitors that macOS offers no sharp sizes for.
- **Brightness and volume keys** on monitors. Turn them on in the settings; macOS asks for the Accessibility permission.
- **Your own shortcuts** for the same, which need no permission. The settings list every key.
- **Two layouts**: your displays drawn as they stand on the desk, or a list. Displays you don't want there can be hidden.

Dimming, extra brightness and sharper text end with the app, so quitting it always brings back the normal picture. Built-in brightness and sharper text use parts of macOS that Apple doesn't document, so a macOS update can break them.

## Build

Needs Blood 0.0.30 and the Xcode Command Line Tools.

```sh
blood test
scripts/bundle.sh
open build/BloodScreen.app
```

With an Apple Development certificate the build is signed with it, so macOS keeps the permission for the keys from one build to the next.

The app's program also works in a terminal; run it with `help` to see the commands. `demo 4` shows the panel with four made-up displays, and `welcome` plays the first launch again.

## License

[MIT](LICENSE)
