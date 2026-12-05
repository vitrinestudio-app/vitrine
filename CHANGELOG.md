# Changelog

User-visible changes of Vitrine Studio (app, command line tool, MCP
server, project format). The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versions follow
[Semantic Versioning](https://semver.org/). The integrations (GitHub
Action, GitLab components, fastlane plugin, agent skill) have their own
versions and are not listed here.

New entries go under **Unreleased**. At a release the section is renamed to
the version and date; the release workflow copies it into the draft
release notes (`docs/dev/releasing.md`).

## [Unreleased]

## [1.1.1] – 2026-12-05

### Fixed

- **In-app update no longer hangs on "Installing…"** (macOS, Linux) when
  the MCP server is switched on: the update was installed, but the app did
  not restart. Updates from 1.1.1 on restart normally. The update *to*
  1.1.1 from 1.0.0 or 1.1.0 can still hang this way once: quit the app and
  start it again – 1.1.1 is already installed.

## [1.1.0] – 2026-12-05

### Added

- **Full-colour device frames.** Built-in frames (*Stylized*, *Detailed*)
  can be drawn in one bold colour, as often seen in screenshots of kids'
  and family apps. New device fields, also in the inspector and as variant
  overrides:
  - `bezel_color` – colour of the bezel between housing and screen:
    `#RRGGBB`, `@name` or `match` (the housing colour);
  - `bezel_width` – bezel width in lu per 1000 lu of device width; the
    screen shrinks or grows inside, the device's outer size stays
    (`catalog_devices` lists each model's default);
  - `screen_ring: {color, width}` – a narrow ring right around the screen;
  - `island: none` – no Dynamic Island, notch, punch-hole or front camera;
    `island_color` colours them instead.
- Device `color` accepts a project colour (`color: "@orange"`).
- **Android foldables.** Two new book-style frames, each open and folded:
  *Android foldable 4:3* (`android-fold`, opens to landscape) and *Android
  foldable 1:1* (`android-fold-square`). **Fold** switches between the
  states, as with the iPhone Duo.
- **Google Play foldable targets** for the new Foldable section of the
  store listing (required from April 2027): `play-foldable-inner-11`
  (2106×2106), `play-foldable-inner-43` (2688×2016) and
  `play-foldable-outer` (1260×2016), sized like Google's `foldable_1_1` /
  `foldable_4_3` emulator profiles. Google Play has no API for these yet:
  upload them in the Play Console.
- Check `frame_options_ignored` (info): the new fields are set on an
  imported Apple bezel or frame pack (drawn unchanged), a browser window
  or `none`.

### Fixed

- **Upload dialog keeps a running upload.** A click next to the upload
  dialog no longer closes it while an upload is shown. Reopening the dialog
  shows the running upload again – or its result, if it finished while the
  dialog was closed – instead of a new plan.

## [1.0.0] – 2026-11-13

First public release: canvases with pages, device frames (built-in, Apple
Product Bezels, frame packs), texts and translations, targets and
variants, design checks, export (own and fastlane layout), upload to App
Store Connect and Google Play, templates, MCP server, command line tool.

[Unreleased]: https://github.com/vitrinestudio-app/vitrine/compare/v1.1.1...HEAD
[1.1.1]: https://github.com/vitrinestudio-app/vitrine/compare/v1.1.0...v1.1.1
[1.1.0]: https://github.com/vitrinestudio-app/vitrine/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/vitrinestudio-app/vitrine/releases/tag/v1.0.0
