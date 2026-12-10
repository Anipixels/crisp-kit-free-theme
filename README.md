# Crisp Kit Free Theme

A flat, rounded UI theme for casual and mobile-style games, in mint green. One Godot 4 `Theme` resource styles the standard
controls - buttons, check boxes, switches, sliders, progress bars, text fields, panels, tooltips - and adds type variations
for a window, ribbon, round buttons, level-select tiles and a coin pill. It comes with the 57 PNG pieces it is built from
(26 themed pieces, 3 colour pieces, 20 white icons, 8 input prompts), each at 1x and 2x.
It is the free sampler of [Crisp Kit](https://anipixels.itch.io/crisp-kit).

![The demo scene: standard controls styled by the theme](screenshot.png)

## Install

**From the Asset Library (inside Godot):** open the **AssetLib** tab, search for "Crisp Kit Free Theme", press **Download**, then **Install**.
Everything lands in `res://addons/crisp_kit_free/`.

**By hand:** download this repository (or `git clone` it) and copy the `addons/crisp_kit_free` folder into your project,
so that it sits at `res://addons/crisp_kit_free`. The scenes and resources point at that path, so keep the folder name.

To try the demo, open `res://addons/crisp_kit_free/demo/kit_free_demo.tscn` and press **Run Current Scene** (F6).
A `git clone` of this repository also opens as a Godot project of its own and runs the demo with F5
(zip downloads leave `project.godot` out on purpose, so they contain only the `addons/` folder).

## Use

```gdscript
# Whole project: Project Settings > GUI > Theme > Custom = res://addons/crisp_kit_free/crisp_kit_free.tres
# Or one branch of the UI, from code:
$Menu.theme = preload("res://addons/crisp_kit_free/crisp_kit_free.tres")

$Menu/Close.theme_type_variation = &"ButtonRound"      # extra shapes are type variations
$Menu/Close.custom_minimum_size = Vector2(64, 70)
$Menu/Close.icon = preload("res://addons/crisp_kit_free/textures/1x/icons_white/close.png")
```

`crisp_kit_free.tres` uses the 1x textures. The pieces are drawn for layouts of about 960 x 540 to 1280 x 720. For 1080p-and-up or HiDPI layouts use
`crisp_kit_free_2x.tres`, which is the same theme built on the 2x textures with every size doubled.
Fixed-size pieces (noted below) do not stretch: give those nodes the stated minimum size, doubled for the 2x theme.

## What the theme covers

| Control / type | What it gets | Pieces used |
|---|---|---|
| `Button` (and `OptionButton`, which inherits it) | normal, hover, pressed, disabled | `button_medium_*` (all four states) |
| `CheckBox` | checked / unchecked icons | `checkbox_on`, `checkbox_off` |
| `CheckButton` | on / off switch | `toggle_on`, `toggle_off` |
| `ProgressBar` | track and fill | `progress_track`, `progress_fill` |
| `HSlider` | track, filled part, knob | `slider_track`, `slider_fill`, `slider_knob_normal` |
| `LineEdit`, `TextEdit` | field background | `input_normal` |
| `Panel`, `PanelContainer` | white rounded panel | `panel` |
| Tooltips (`TooltipPanel`, `TooltipLabel`) | dark bubble, white text | `tooltip` |
| `Label` | dark text for the white panels | - |

Type variations (set **Theme > Type Variation** on the node):

| Variation | Base | Notes |
|---|---|---|
| `ButtonRound` | Button | round icon button. Fixed-size art: give the node a minimum size of 64 x 70 |
| `ButtonFlat` | Button | outline button for secondary actions |
| `LevelTile` | Button | level-select tile, minimum size 80 x 88. Disabled = the locked tile with a padlock |
| `PanelInset` | PanelContainer | sunken grey area inside a panel |
| `WindowPanel` | PanelContainer | window with a coloured header (52 px); put a `LabelTitle` over the header |
| `Ribbon` | PanelContainer | title ribbon, fixed height 64 |
| `ResourcePill` | PanelContainer | dark pill for a coin / gem counter, fixed height 40 |
| `TooltipBox` | PanelContainer | the tooltip bubble as a normal container |
| `Badge` | PanelContainer | 28 px notification circle (minimum size 28 x 28) |
| `LabelTitle` | Label | large white text with a shadow, for ribbons and window headers |
| `LabelMuted` | Label | small grey text |
| `LabelOnBackground` | Label | white text for labels placed straight on a dark background |

## What it does not cover

Only pieces that exist in the free sampler are used, so some controls are left alone on purpose:

- **Radio buttons, tabs, scroll bars, popup menus, item lists, trees, spin boxes, vertical sliders, separators**: the sampler has no
  pieces for them, so they keep Godot's default look. (A `CheckBox` in a `ButtonGroup` shows Godot's default radio icon.)
- **Disabled check box / switch art**: the sampler has none, so disabled ones reuse the normal art with greyed text.
- **Hover art for `ButtonRound`, `ButtonFlat`, `LevelTile`, and a hover knob for the slider**: not in the sampler. Hover looks like normal;
  `ButtonFlat` and `LevelTile` darken the normal art when pressed, and a disabled `ButtonRound` / `ButtonFlat` is the normal art faded.
- **Focus art**: keyboard focus is drawn as a plain 2 px outline (a `StyleBoxFlat`, not one of the pack's pieces). Text fields have no
  separate focus or read-only art; read-only is the normal field faded.
- **Font**: none is bundled. The theme emboldens whatever font the project uses (Godot's default if you set none).
  A rounded bold font such as Baloo 2, Fredoka or Nunito suits it.
- **Other colours**: mint only.

## What is in it

120 files, 224 KB. The 114 PNGs are the sampler's pieces at 1x and 2x (57 each); the icons and prompts are not part of
the Theme but are there for your buttons and HUD (see the demo scene).

- `./` - `LICENSE.txt`, `README.md`, `crisp_kit_free.tres`, `crisp_kit_free_2x.tres`
- `demo/` - `kit_free_demo.gd`, `kit_free_demo.tscn`
- `textures/1x/common/` - `coin.png`, `star_empty.png`, `star_full.png`
- `textures/1x/icons_white/` - 20 files (.png)
- `textures/1x/mint/` - 26 files (.png)
- `textures/1x/prompts_light/` - `key_a.png`, `key_d.png`, `key_s.png`, `key_space.png`, `key_w.png`, `mouse_left.png`, `pad_a.png`, `pad_b.png`
- `textures/2x/common/` - `coin.png`, `star_empty.png`, `star_full.png`
- `textures/2x/icons_white/` - 20 files (.png)
- `textures/2x/mint/` - 26 files (.png)
- `textures/2x/prompts_light/` - `key_a.png`, `key_d.png`, `key_s.png`, `key_space.png`, `key_w.png`, `mouse_left.png`, `pad_a.png`, `pad_b.png`

## Full pack

**[Crisp Kit on itch.io](https://anipixels.itch.io/crisp-kit)** ($6.99) has **100 pieces in each of 8 colour themes** (mint, sky, gold, coral, violet, pink, slate, light), **127 icons** in white and dark, **93 keyboard / mouse / gamepad prompts** in two styles and **15 colour pieces** — 1,255 images (3,765 files as PNG 1x, PNG 2x and SVG), plus **16 matched UI SFX** (`OGG + WAV`), Godot 4 theme + `ui_audio.gd` script, an offline `CATALOG.html` browser, and starter `Unity/CrispUiAudio.cs`.

Or save with bundles: get 8 UI, icon and font packs in the [Crisp Complete UI & Icons Bundle](https://itch.io/s/229393/crisp-complete-ui-icons-bundle) ($11.99, normally $49.92) or all 24 Crisp packs in the [Crisp Everything Bundle](https://itch.io/s/203391/crisp-everything-bundle) ($17.99, normally $145.76).

## Free browser tools & Godot 4 guides

- [UI sound board](https://anipixels.github.io/tools/ui-sound-board/) — search and play 206 free SFX samplers in browser
- [SFX pitch & variation studio](https://anipixels.github.io/tools/sfx-pitch-studio/) — test semitone shifts, random pitch jitter and copy Godot 4 / Unity code
- [Sprite sheet grid & FPS inspector](https://anipixels.github.io/tools/sprite-sheet-inspector/) — slice grids, inspect origin crosshairs and preview animation speed
- [Audio loudness & loop-seam checker](https://anipixels.github.io/tools/audio-loop-checker/) — measure peak dBFS, RMS, dead air and loop-seam joins locally
- [How-to guides](https://anipixels.github.io/guides/) — 19 tested step-by-step tutorials for Godot 4, Unity (C#) and Ren'Py 8

## Godot version

Written for **Godot 4.3 and newer** (GDScript only, no C#, no GDExtension, no feature known to need 4.4 or later).
Tested on **Godot 4.7.2 stable (the .NET editor build, run headless on Windows 11)**: headless import plus a script that loads every file and exercises the public API,
with no errors or warnings. It has **not** been run on 4.3 - 4.6; if something misbehaves there, please open an issue.

The demo scene was also rendered once in a real window to make `screenshot.png`; individual hover, pressed and focus states
were checked by loading, not by eye.

## Licence

This free repository has two licences, both standard and both fine for commercial games:

- **Assets** - the images (PNG), Theme resources (.tres) and the demo scene (.tscn) - are under **Creative Commons Attribution 4.0 International (CC BY 4.0)**.
  Use, edit and ship them in anything, including commercial projects, as long as you give credit.
  A line like this in your credits is enough: `Crisp Kit Free Theme by Anipixels - https://anipixels.itch.io/crisp-kit`
- **Code** - every `.gd` file - is under the **MIT licence**.

See `LICENSE` (assets) and `LICENSE-CODE` (code); a copy of both is in `addons/crisp_kit_free/LICENSE.txt`.
This applies to the files in this repository only. The paid full pack has its own licence (no attribution needed, no redistribution).

## How it was made

The images are generated procedurally by code written with an AI assistant (Claude). No AI image or audio generators were used, and nothing is traced or taken from third-party assets.
