<img src="assets/AppIcon.svg" alt="" width="128">

# BloodScreen

Open-source display control for the macOS menu bar, written in [Blood](https://github.com/anomalyco/blood).
Early development. Needs macOS 15 or newer on Apple Silicon.

## Works today

- Brightness, contrast and volume of external monitors that support it, and brightness of built-in displays
- Two layouts: your displays drawn as they stand on the desk, or a list. Displays you don't want there can be hidden.
- Switching resolutions, including ones macOS hides. A change made in the menu goes back after 15 seconds unless you keep it.

## Planned

- Dimming below the monitor's minimum, and brightness keys
- Sharp scaling (HiDPI) for monitors macOS doesn't offer it on
- Extra brightness on XDR displays

## Build

Needs Blood 0.0.30 and the Xcode Command Line Tools.

```sh
blood test
scripts/bundle.sh
open build/BloodScreen.app
```

The app's program also works in a terminal; run it with `help` to see the commands. `demo 4` shows the panel with four made-up displays, and `welcome` plays the first launch again.

## License

[MIT](LICENSE)
