# Asset Library submission - Crisp Kit Free Theme

Paste these into https://godotengine.org/asset-library/asset/submit (log in first). Nothing has been submitted or pushed yet.
The repository URL assumes the GitHub account is `Anipixels` and the repository is named as suggested; adjust if not.

| Field | Value |
|---|---|
| Asset Name (title) | Crisp Kit Free - Casual Game UI Theme |
| Category | Misc |
| Godot version | 4.3 (tested only on 4.7.2 stable (the .NET editor build, run headless on Windows 11); see the note below) |
| Version | 1.0.0 |
| Repository host | GitHub |
| Repository URL | https://github.com/Anipixels/crisp-kit-free-theme |
| Issues URL | https://github.com/Anipixels/crisp-kit-free-theme/issues |
| Download Commit | the full 40-character hash of the commit you pushed (`git rev-parse HEAD`) |
| Icon URL | https://raw.githubusercontent.com/Anipixels/crisp-kit-free-theme/main/icon.png |
| License | CC-BY-4.0 (the form takes one licence; the description says the GDScript is MIT) |
| Suggested repo name | crisp-kit-free-theme |

Preview: type **Image**, image URL and thumbnail URL both
`https://raw.githubusercontent.com/Anipixels/crisp-kit-free-theme/main/screenshot.png`

## Short description

(For the GitHub repository "About" line; the Asset Library form has no short-description field.)

A free flat, rounded UI Theme for casual and mobile-style games (mint), with 57 PNG pieces: buttons, panels, window, check box, switch, slider, progress bar, icons, input prompts.

## Description (long)

```
A flat, rounded UI Theme for casual and mobile-style games (mint green), with the PNG pieces it is built from.

Set res://addons/crisp_kit_free/crisp_kit_free.tres as your project theme (or on any Control) and these are styled:
- Button (normal, hover, pressed, disabled), OptionButton, CheckBox, CheckButton (switch), ProgressBar, HSlider, LineEdit, TextEdit,
  Panel, PanelContainer, tooltips, Label.
- Type variations: ButtonRound, ButtonFlat, LevelTile (with a locked state), WindowPanel, PanelInset, Ribbon, ResourcePill, TooltipBox,
  Badge, LabelTitle, LabelMuted, LabelOnBackground.
- A 2x version of the theme for 1080p-and-up / HiDPI layouts.

Also included: 57 PNG pieces at 1x and 2x - 26 themed pieces, 3 colour pieces (stars, coin), 20 white icons and 8 keyboard / mouse /
gamepad prompts - and a demo scene: addons/crisp_kit_free/demo/kit_free_demo.tscn

Not covered, because the free sampler has no pieces for them: radio buttons, tabs, scroll bars, popup menus, item lists, vertical sliders.
No font is bundled. Installs into addons/crisp_kit_free. Written for Godot 4.3+, tested on 4.7.2.

This is the free sampler of Crisp Kit, which has 100 pieces in each of 8 colour themes, 127 icons, 93 input prompts and a full Godot
theme per colour: https://anipixels.itch.io/crisp-kit

Licence: images, Theme and scene files CC BY 4.0 (credit "Crisp Kit Free Theme by Anipixels" with the link above); GDScript MIT.
How it was made: every shape is drawn procedurally by code written with an AI assistant (Claude). No AI image generators.
```

## Notes before you submit

- Godot version: the addon is written for 4.3+, but it has only been run on 4.7.2. Choosing "4.3" in the form is a claim that
  it works there. If you would rather claim only what was tested, pick the newest 4.x entry the form offers instead.
- The `.gitattributes` file marks everything except `addons/` as `export-ignore`, so the zip the Asset Library downloads
  contains only `addons/crisp_kit_free/` (with its own README and licence copy).
- `LICENSE` holds the CC BY 4.0 notice and link, not the full legal text of the licence (it could not be fetched while building
  this offline). If you want GitHub to detect the licence, replace the body of `LICENSE` with the official text from
  https://creativecommons.org/licenses/by/4.0/legalcode.txt and keep the attribution lines at the top.
