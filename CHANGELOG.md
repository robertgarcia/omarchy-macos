# Changelog

All notable changes to this project are listed here. Versions follow [Semantic Versioning](https://semver.org/).

## [0.1.3] - 2026-12-06

### Fixed

- **Layer 5:** the Finder button in the dock opens the file manager again. Omarchy 4.6 replaced Nautilus with Folio and the update uninstalls Nautilus, so the dock now pins whichever of the two is installed, and the hook gives Folio the Finder icon while the theme is `macos`.

## [0.1.2] - 2026-12-06

### Fixed

- **Omarchy 4.6:** the theme works again after the update to Omarchy 4.6.0 with Hyprland 0.57.2.
  - **Layer 6:** the traffic lights are back on every window. Omarchy now configures the titlebar plugin after the theme, only on floating windows and with its own buttons; the theme applies its settings after Omarchy's.
  - **Layer 4:** the hook sets the WhiteSur icons, since Omarchy no longer reads `icons.theme`.
  - **Layer 5:** the hook turns off Omarchy's new dock while the theme is `macos`, so it no longer shows up over this one, and restores it when you switch themes.

## [0.1.1] - 2026-11-07

### Changed

- **Layer 5:** smaller dock, with 28 px icons instead of 32 px.
- README: a note that `omarchy theme install` does not work with this repository, and a new dock screenshot.
- Code of conduct: a contact email for reports.

## [0.1.0] - 2026-11-06

First public release. Tested on Omarchy 4.5.0 with Hyprland 0.56.2.

### Added

- **Layer 0:** `scripts/backup.sh` and `scripts/rollback.sh`, with a round-trip test against a fake `$HOME`.
- **Layer 1:** the Omarchy theme `macos`, with macOS dark mode colors and two original wallpapers.
- **Layer 2:** squircle-like corners, soft shadows, blur, and AppKit-like window and workspace animations.
- **Layer 3:** a top bar laid out like macOS (`scripts/bar-layout.py`), translucent with blur.
- **Layer 4:** Inter as the UI font, WhiteSur icons and GTK theme (libadwaita included) and the macOS cursor, all bound to the theme through a theme-set hook.
- **Layer 5:** an always-visible dock (`nwg-dock-hyprland`) that prefers the external monitor.
- **Layer 6:** traffic-light buttons on every window, using Omarchy's own `hyprbars` build. Minimized windows come back from the dock.

[0.1.3]: https://github.com/robertgarcia/omarchy-macos/releases/tag/v0.1.3
[0.1.2]: https://github.com/robertgarcia/omarchy-macos/releases/tag/v0.1.2
[0.1.1]: https://github.com/robertgarcia/omarchy-macos/releases/tag/v0.1.1
[0.1.0]: https://github.com/robertgarcia/omarchy-macos/releases/tag/v0.1.0
