# Snowfront

A dark Omarchy theme inspired by winter landscapes and WWII-era field outposts. Frosted charcoal, field greens and muted signal colors accompany winter landscape photographs.

![Snowfront running on an Omarchy desktop](preview.png)

## Install

```bash
omarchy theme install https://github.com/mohammadraufzahed/omarchy-snowfront-theme
```

Choose **Snowfront** from the theme menu, or run:

```bash
omarchy theme set snowfront
```

Cycle wallpapers with `omarchy theme bg next`. Omarchy generates terminal, shell, and supported application themes from `colors.toml`.

## Applications

- **VS Code, VSCodium and Cursor:** Omarchy generates and selects its local `Omarchy` color theme from Snowfront's palette when theme sync is enabled. Reload the editor if necessary.
- **Obsidian, Foot, btop, Neovim and other supported applications:** Omarchy generates their colors from the same palette; app-specific setup may be needed. GTK applications such as Files follow Omarchy's system theme.
- **Telegram Desktop:** In Settings → Chat Settings → Chat Background → Choose from file, select [`telegram/snowfront.tdesktop-theme`](telegram/snowfront.tdesktop-theme) from a full repository checkout, then preview and keep the changes. Telegram handles its theme separately and it does not follow Omarchy theme changes automatically. Unspecified Telegram colors use its defaults. The Omarchy registry does not install the `telegram/` folder.

## Browsers

Omarchy generates `chromium.theme` from the Snowfront background and applies its browser color policy to Chromium, Google Chrome, Edge, and Brave when the theme is set. Browser policy application may require administrator authorization; existing browser themes can also override its appearance.

For Firefox, [`firefox/userChrome.css`](firefox/userChrome.css) provides a matching toolbar, tabs and menus without an add-on. Copy it to `chrome/userChrome.css` in your Firefox profile, enable `toolkit.legacyUserProfileCustomizations.stylesheets` in `about:config`, and restart Firefox. Back up and merge any existing `userChrome.css`; do not overwrite your customizations. Find the profile under **Help → More troubleshooting information → Profile Directory**. The stylesheet remains active when switching Omarchy themes; remove it to undo.

From a full repository checkout, `bash scripts/setup-firefox.sh /path/to/profile` installs both files when neither already exists. It refuses to overwrite existing settings. Firefox must be restarted. Scripts and `firefox/` assets are not installed by the Omarchy registry.

The optional Firefox theme source is in [`firefox/manifest.json`](firefox/manifest.json). To preview it temporarily, open `about:debugging#/runtime/this-firefox`, choose **Load Temporary Add-on**, and select the manifest from a repository checkout. Permanent installation requires signing through [Firefox Add-ons](https://addons.mozilla.org/developers/).

For frosted browser windows, enable `omarchy hyprland window transparency glassy` and add the following to `~/.config/hypr/looknfeel.lua`, then reload Hyprland:

```lua
hl.window_rule({ match = { tag = "firefox-based-browser" }, opacity = "0.94 0.90 1.0" })
hl.window_rule({ match = { tag = "chromium-based-browser" }, opacity = "0.94 0.90 1.0" })
```

These rules fade the **whole browser window**, including web pages, and keep fullscreen opaque. Glassy mode affects the desktop globally; remove the rules and run `omarchy hyprland window transparency transparent` to undo. Normal Chrome/Chromium extensions cannot make only the toolbar transparent to the desktop. Omarchy's registry does not install the `firefox/` directory; clone the repository to access it.

## Orca

The [`orca/`](orca/) folder contains an Orca app-theme plugin using the Snowfront palette. From a full repository checkout, install it with `orca-ide plugin install ./orca`, then select **Snowfront** in Orca's appearance settings. The Omarchy registry does not install this folder. The Orca theme controls colors, not window transparency.

## Wallpaper credits

The photographs below were downloaded from Unsplash and center-cropped to 16:9. They depict winter landscapes, not wartime scenes.

| Wallpaper | Photographer and source |
| --- | --- |
| `photo-qjfDfENa2BE.webp` | [Tristan Frank](https://unsplash.com/photos/qjfDfENa2BE) |
| `photo-L8p9qMMiCWs.webp` | [Harri P](https://unsplash.com/photos/L8p9qMMiCWs) |
| `photo-3niSyUkD7lc.webp` | [Ryan Klaus](https://unsplash.com/photos/3niSyUkD7lc) |
| `photo-e_z1BLzRbS8.webp` | [Krists Luhaers](https://unsplash.com/photos/e_z1BLzRbS8) |
| `photo-iwYm_23zLI0.webp` | [Lukas Seitz](https://unsplash.com/photos/iwYm_23zLI0) |
| `photo-0FRLYhcxsnI.webp` | [Unsplash photo](https://unsplash.com/photos/0FRLYhcxsnI) |
| `photo-Bkci_8qcdvQ.webp` | [Kalen Emsley](https://unsplash.com/photos/Bkci_8qcdvQ) |
| `photo-AvkE2aDr6cA.webp` | [Luca Cavallin](https://unsplash.com/photos/AvkE2aDr6cA) |
| `photo-OMg8XtaxZT8.webp` | [Alan Rostovtev](https://unsplash.com/photos/OMg8XtaxZT8) |
| `photo-EVpS8wgZMgU.webp` | [noelle](https://unsplash.com/photos/EVpS8wgZMgU) |

The theme configuration is available under the [MIT License](LICENSE). The wallpaper photographs remain subject to the [Unsplash License](https://unsplash.com/license); they are not covered by the MIT License.
