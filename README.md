# Sunbreak — Omarchy Theme

A dark theme for [Omarchy](https://omarchy.org/) in storm grey and fog: graphite surfaces, fog-white text and one warm accent, like sunlit sand under a heavy sky. Rust, lichen, glacier teal, slate blue and heather support it, all muted.

![Sunbreak preview](preview.png)

## Install

```bash
omarchy theme install https://github.com/moorgv/omarchy-sunbreak-theme
```

One command gives you colors in every app, gradient window borders, bar, menus, lock screen, wallpapers and intros. Made for Omarchy 4.6 and later. Change background with `Super + Ctrl + W`.

Want rounded corners, blur and see-through windows too? See [window effects](#optional-window-effects).

## Wallpaper intros

![The four wallpaper intros, one after the other](intros.webp)

*Each intro plays at login or when you change background, then rests on the still image.*

## Colors

| Role | Color | Hex | Contrast on background |
| --- | --- | --- | --- |
| Background | Storm graphite | `#1a1e21` | – |
| Foreground | Fog white | `#d8d7d2` | 11.6:1 |
| Dark foreground | Mist | `#8f979b` | 5.7:1 |
| Accent | Sunlit sand | `#debc93` | 9.4:1 |
| Red | Rust | `#cf7360` | 5.0:1 |
| Orange | Ochre | `#d58f4e` | 6.3:1 |
| Yellow | Dry grass | `#d2c67c` | 9.7:1 |
| Green | Lichen | `#93b594` | 7.4:1 |
| Cyan | Glacier teal | `#74c0c4` | 8.1:1 |
| Blue | Slate | `#929cc2` | 6.2:1 |
| Magenta | Heather | `#c893b4` | 6.6:1 |

## Wallpapers

All are 5120×2880 WebP. They were generated with Grok at 1280×720, upscaled 4× with Real-ESRGAN, then color corrected and given a fine film grain.

| File | Scene |
| --- | --- |
| `1-stormsand` | A sunlit dune under layered storm clouds |
| `2-larch-mist` | Amber larches in a foggy pine forest |
| `3-black-shore` | Sea stacks off a black beach, with a thin line of warm light |
| `4-rust-birch` | Rust-red birches in front of misty ridges |

### How the intros work

Each wallpaper has a 5.5-second intro that plays when you log in, change background or switch to the theme. The scene starts grey and covered in fog, the fog drifts away between the trees and ridges, and the sun breaks through. All motion slows to a stop on the still image, so nothing keeps running afterwards.

The intros are 3840×2160 at 60 fps (H.264), in `backgrounds/intros/`. They are rendered from the wallpapers themselves with a depth map for each scene. Turn them off with `omarchy theme bg intro disable`.

## Files

- `colors.toml`: the palette. Omarchy generates the colors of terminals, editors, the browser and more from it.
- `shell.toml`: the bar, menus, notifications and lock screen, in smoked graphite. It replaces the generated file, so change its colors together with `colors.toml`.
- `hyprland.lua`: borders, gaps, rounding, shadows, blur, see-through unfocused windows and a sliding workspace animation. Optional, see below.

## Optional: window effects

For safety, Omarchy never loads `*.lua` files from an installed theme, since they run as code when you log in. `hyprland.lua` is therefore left out, and your own gaps, corners and blur stay as they are. It adds:

- tighter gaps, rounded corners, soft shadows and blur
- terminals and Files at 88% opacity when not focused (Omarchy's default is 96%)
- workspaces that slide sideways

If you want those too, read through `hyprland.lua`, then use your own copy of the theme instead:

```bash
omarchy theme remove sunbreak
git clone https://github.com/moorgv/omarchy-sunbreak-theme ~/Projects/omarchy-sunbreak-theme
ln -sT ~/Projects/omarchy-sunbreak-theme ~/.config/omarchy/themes/sunbreak
omarchy theme set sunbreak
```

## License

[MIT](LICENSE)
