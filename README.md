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

## Browsers

Omarchy generates `chromium.theme` from the Snowfront background and applies its browser color policy to Chromium, Google Chrome, Edge, and Brave when the theme is set. Browser policy application may require administrator authorization; existing browser themes can also override its appearance.

The Firefox color theme source is in [`firefox/`](firefox/). Firefox does not support installing unsigned themes permanently in standard releases. To preview it temporarily, open `about:debugging#/runtime/this-firefox`, choose **Load Temporary Add-on**, and select `firefox/manifest.json` from a repository checkout. A permanent, shareable installation requires publishing the theme on [Firefox Add-ons](https://addons.mozilla.org/developers/); Omarchy's theme installer does not install Firefox add-ons.

For compositor-level frosted glass, run `omarchy hyprland window transparency glassy`. This is a **desktop-wide setting**, not a browser or Snowfront setting. Browsers may draw opaque surfaces, so their toolbars and web pages may not become transparent; Firefox theme colors alone do not create real blur. Switch back with `omarchy hyprland window transparency transparent` or `opaque`.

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
