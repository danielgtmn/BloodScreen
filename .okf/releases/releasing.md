---
type: Playbook
title: "Publishing a version"
description: "Raise the version, describe it, merge, push a tag. GitHub does the rest."
tags: [release, ci]
status: stable
generated: { by: claude-code/claude-opus-5-6, at: 2027-01-01T19:47:49Z }
stale_after: 2028-01-31
sources:
  - id: release-yml
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/.github/workflows/release.yml
    title: .github/workflows/release.yml
  - id: release-sh
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/scripts/release.sh
    title: scripts/release.sh
  - id: page-yml
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/.github/workflows/page.yml
    title: .github/workflows/page.yml
---

# Steps

1. Raise `version` in `package.blood` and add a section `## <version>` to `CHANGELOG.md`.
2. Bring both to `main` with a pull request.
3. `git tag v1.2.3 origin/main && git push origin v1.2.3`

# What GitHub does

1. Stops if the tag and `package.blood` disagree.[^release-yml]
2. Checks, lints, tests and builds on macOS 26. An older SDK gives controls an older look.
3. Signs with Developer ID, has Apple notarise the app, and attaches the ticket.[^release-sh]
4. Makes small updates from the last versions and the signed `appcast.xml`.
   Then `BloodScreen.dmg` to install from, which Apple notarises as well.
5. Publishes the release, then the [page](https://danielgtmn.github.io/BloodScreen/), which takes `appcast.xml` from the latest release.[^page-yml]

Started by hand, the workflow does everything but publish and keeps the result for seven days.

# The installer

`scripts/installer.sh` puts the app, a link to Applications, the picture and the Finder's layout into a disk image. Picture and layout are made by `scripts/installer-look.sh` and kept in `assets/installer/`. The layout finds the picture by the volume's name and the file's path, so neither can change without making it anew.

- The names of the icons stand on red, as the Finder writes them black or white depending on the appearance, and both are readable there.
- It is made after `appcast.xml`. Beside the zips, `generate_appcast` would take it for another version.
- The zips stay: installed apps update from them, and `BloodScreen.zip` is linked from elsewhere.

# Keys

They are in the repository's `release` environment, which only `main` and version tags can use. The Developer ID certificate runs out on 2028-01-31. The key that signs updates can't be replaced, see [updates](/releases/updates.md).

# The list of versions

`appcast.xml` lists the newest version only, since 1.2.0. In 1.1.0 it also listed 1.0.0, with a link to a file that release does not have.

[^release-yml]: .github/workflows/release.yml
[^release-sh]: scripts/release.sh
[^page-yml]: .github/workflows/page.yml
