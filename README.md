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

## Releasing

Released builds update themselves with [Sparkle](https://sparkle-project.org). A build from source has no updater, unless it is told where to look.

1. Once: make the key updates are signed with, `$(scripts/sparkle.sh)/bin/generate_keys`. The private half stays in your keychain. Back it up: without it, no installed app accepts another update.
2. Raise `version` in `package.blood` and describe the changes under that version in `CHANGELOG.md`.
3. Run `scripts/release.sh` with these set:
   - `BLOODSCREEN_FEED`: the address of `appcast.xml`
   - `BLOODSCREEN_DOWNLOADS`: the address the archives will be under, ending in `/`
   - `BLOODSCREEN_UPDATE_KEY`: the public key
4. Upload what is in `build/release`. Keep the earlier archives there, so that the next release can be a small update for people who have one of them.

The app refuses an update, or a list of versions, that was changed after signing.

## License

[MIT](LICENSE). Released builds contain Sparkle, whose license is in the app.
