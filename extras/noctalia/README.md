# Optional: wallpaper-following colours

Nothing in the main repo needs this. `../../vimium-c.css` is a complete, standalone theme
with literal colours. This directory only exists for people already running
[Noctalia](https://github.com/noctalia-dev/noctalia-shell) with matugen.

Change your wallpaper and the theme's surface colours follow it: Omnibar, find bar, panels,
borders. The mode-indicator green and the flash hint magenta stay fixed, because those two carry
meaning.

## Setup

1. Copy the template:

   ```sh
   mkdir -p ~/.config/noctalia/templates
   cp vimium-c.css.template ~/.config/noctalia/templates/vimium-c.css
   ```

2. Append `user-templates.snippet.toml` to `~/.config/noctalia/user-templates.toml`.

3. Change your wallpaper. Noctalia writes `~/.cache/noctalia/vimium-c.css`.

4. Paste that file into **Custom CSS for Vimium C UI** and Save.

Step 4 is manual. Nothing can write extension storage from a shell, so pushing the regenerated
CSS in means closing the browser and reopening it on a debug port. That's a lot of ceremony for a
colour change.

## Placeholders

The template uses Noctalia's matugen roles: `mSurface`, `mOnSurface`, `mSurfaceVariant`,
`mOnSurfaceVariant`, `mOutline`, `mPrimary`, `mSecondary`, `mTertiary`. Material You contrast-checks
every `mX` / `mOnX` pair, which keeps link hints readable whatever the wallpaper is.

If the generated file ever contains unresolved `{{colors.*}}` placeholders, don't paste it:
fall back to the stock `vimium-c.css`.
