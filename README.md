<img src="assets/AppIcon.svg" alt="" width="128">

# BloodScreen

Open-source display control for the macOS menu bar, written in [Blood](https://github.com/anomalyco/blood).
Needs macOS 15 or newer on Apple Silicon.

**[Download BloodScreen](https://github.com/danielgtmn/BloodScreen/releases/latest/download/BloodScreen.dmg)**, open it, drag the app into your Applications folder and start it there. It keeps itself up to date.

## What it does

- **Brightness, contrast and volume** of external monitors that support it, and brightness of built-in displays. Displays without a brightness of their own get one from the app.
- **Dimming** below a monitor's minimum. It is remembered for each display, unless you turn that off.
- **Extra brightness** on XDR displays, beyond their usual maximum. It uses more power and makes the display warmer.
- **Resolutions**, including ones macOS hides. A change goes back after 15 seconds unless you keep it.
- **Sharper text** on monitors that macOS offers no sharp sizes for.
- **Brightness and volume keys** on monitors. Turn them on in the settings; macOS asks for the Accessibility permission.
- **Your own shortcuts** for the same, which need no permission. The settings list every key.
- **Keep Mac awake** for 1 hour, 4 hours or until you turn it off, if you like with the lid closed too. It ends at 10% battery, and with the lid option on also when the Mac gets hot.
- **Two layouts**: your displays drawn as they stand on the desk, or a list. Displays you don't want there can be hidden.

Dimming, extra brightness, sharper text and keeping awake end with the app, so quitting it always brings back the normal picture and lets the Mac sleep. Built-in brightness and sharper text use parts of macOS that Apple doesn't document, so a macOS update can break them.

## Something not working?

[Open an issue](https://github.com/danielgtmn/BloodScreen/issues/new) and say which Mac, macOS version and monitor you have. Please report security problems [privately](SECURITY.md).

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

GitHub does all of it, from building to publishing:

1. Raise `version` in `package.blood` and describe the changes under that version in `CHANGELOG.md`.
2. Bring both to `main` with a pull request, which has to pass the check.
3. Push a tag with the same version from there: `git tag v1.2.3 origin/main && git push origin v1.2.3`. A released version can't be changed afterwards.

The [release workflow](.github/workflows/release.yml) tests and builds the app, signs it, has Apple notarise it, makes small updates from the last versions, publishes the release and puts the signed list of versions on the project page. Started by hand, it does everything but publish and keeps the result for a look.

Its keys are in the repository's `release` environment. The one that signs updates can't be replaced: without it, no installed app accepts another update, so keep a backup.

The app refuses an update, or a list of versions, that was changed after signing.

## License

[MIT](LICENSE). Released builds contain Sparkle, whose license is in the app.
