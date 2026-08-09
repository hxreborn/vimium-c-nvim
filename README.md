# vimium-c-nvim

![s labels every link and follows one, gi drops into the search box with the insert badge, then find, the Omnibar, and c-o back](assets/demo.gif)

A Neovim-flavoured theme and keymap for [Vimium C](https://github.com/gdh1995/vimium-c). It gives
the extension a lualine-style mode indicator, flash.nvim-style link hints, a themed Omnibar and
find bar, and a handful of search-engine keywords. Works in Chrome, Chromium, Edge and Firefox.

## Why

Vimium C's stock UI works fine and it's loud. Yellow gradient chips on every link, a plain black
mode box floating in from the bottom-right corner. If you spend your day in Neovim,
this makes the browser match it: the same `#ff007c` labels flash.nvim uses, and a solid mode block
where lualine puts one.

![Stock Vimium C compared with vimium-c-nvim](assets/before-after.png)

Contrast drove most of the colour decisions. You look at link hints more than any other surface,
and plenty of dark Vimium themes put dark text on a dark chip. Every pair here is a solid fill
with its own foreground.

## Install

First, open Vimium C's options. On Chrome, Chromium or Edge that is `chrome://extensions`, then
Vimium C, then Details, then Extension options. On Firefox it is `about:addons`, then Vimium C,
then Preferences.

On a fresh Vimium C, install everything at once: download [`settings.json`](settings.json), press
"Import settings" at the bottom of the options page, and pick the file. That's the theme, the
keymap, the search keywords and the exclusions in one step. Vimium C asks you to confirm before
it applies anything, and on a browser that already syncs its settings it asks a second time about
keeping sync on. Both dialogs are part of a normal import. Declining the first one shows "You
cancelled importing" and changes nothing.

Importing replaces your entire setup. If you already have key mappings, search engines or
exclusions you want to keep, paste the pieces you want instead. There's no build step, every part
is a copy-paste field on the same page.

For the theme, paste [`vimium-c.css`](vimium-c.css) into "Custom CSS for Vimium C UI" and press
"Save changes". Everything below is optional.

For the keymap, paste [`config/keymap.txt`](config/keymap.txt) into "Custom key mappings" and
save. Read [what it changes](#keymap) first, because it moves link hints off `f`.

For the search keywords, append [`config/search-engines.txt`](config/search-engines.txt) to
"Search engines". Leave what's already in the box alone, because these are additions and not a
replacement list.

[`config/exclusions.json`](config/exclusions.json) lists sites where Vimium is switched off
entirely. Add them by hand under "Excluded URLs and keys", one row each, with the pattern on the
left and the keys field empty.

Saving applies the change straight away. Tabs you already have open pick it up without a reload.

## What it themes

| surface | what it looks like |
| --- | --- |
| link hints | flat `#ff007c` fill, white bold labels, no gradient |
| mode indicator | solid `#a9dc76` block flush to the bottom-left corner, uppercase, Nerd Font glyph |
| Omnibar | monospace URLs, a dimmed second line, one highlighted row |
| find bar | cyan query, match count pushed to the right edge |
| current find match | the same magenta as the hints |
| `gi` field markers | candidate fields turn magenta, brightest on the one it picked |

Nothing else changes. The help overlay, the hint alphabet and the command names are all stock
Vimium C.

Ordinary text selection stays browser-blue. Vimium injects its page-level `::selection` rule only
while find mode runs, so outside find there is no rule for a theme to override.

### Link hints

`s` labels every link in view, the same key flash.nvim jumps with. Characters you've already
typed turn pink, and labels that stop matching fade back rather than disappear. The last one
standing takes a white outline.

![Link hints on a Wikipedia article](assets/hints.png)

### Mode indicator

`i` draws it in the bottom-left corner, where lualine sits, instead of Vimium's default spot inset
from the bottom-right. It carries page messages too, like "open link in current tab" after a hint.

`gi` raises the same badge when it drops into a field. That's the keymap's doing: stock `gi` never
shows it, so the mapping chains `focusInput` into `enterInsertMode`.

![The insert mode badge](assets/mode-indicator.png)

### Omnibar

`T` fuzzy-switches between open tabs. URLs are monospace, the row you are on is filled, and the
matched characters stay brighter than the rest.

![The Omnibar as a tab switcher](assets/omnibar.png)

`o` takes a search keyword as the first word. Here `nv` sends the rest of the line to the Neovim
docs.

![The Omnibar with the nv search keyword](assets/omnibar-search.png)

### Find bar

`/` puts the query in cyan at the bottom-left with the match count on the right, and paints the
match you are on in magenta.

![The find bar on the practice page](assets/find.png)

## Keymap

Optional and opinionated: hints move to `s`, `H` and `L` become tab navigation, and `<space>`
acts as a leader.

| key | does | note |
| --- | --- | --- |
| `s` / `S` | link hints, current / new tab | flash.nvim's jump key, replaces `f` / `F` |
| `H` / `L` | previous / next tab | replaces go back / forward |
| `<c-o>` / `<c-i>` | back / forward in history | Vim's jumplist keys, since `H` and `L` are taken |
| `gi` | focus a field, badge raised | stock `gi` focuses silently |
| `\` | pass the next key to the page | for sites with their own shortcuts |
| `<space>fh` | Omnibar, history only | not bound by default |
| `<space>b…` | tab management | `bd` close, `bo` close others, `br` restore, `bp` pin |

Everything else is stock Vimium C. These are all defaults, and all easy to never discover:

| key | does |
| --- | --- |
| `^` | last-used tab, the way Vim's alternate buffer works |
| `ge` / `gE` | edit the current URL in the Omnibar |
| `T` | fuzzy-switch between open tabs |
| `yf` | copy a link's URL by hint |
| `gu` / `gU` | up one URL level, or to the site root |
| `m` / `` ` `` | set and jump to marks |
| `?` | the help overlay, listing whatever keys you ended up with |

If you would rather keep `f` for hints, delete the `unmap f` and `unmap F` lines along with the two
`map s` lines from `keymap.txt`.

## Search keywords

Open the Omnibar with `o`, type the alias, then a space, then your query. Typing the alias on its
own opens the site.

| alias | goes to |
| --- | --- |
| `vh` | Vim help (vimhelp.org) |
| `nv` | Neovim docs |
| `vc` | Vimium C issues and wiki |
| `aw` | Arch Wiki |

Vimium C already ships `gh` for GitHub, `w` for Wikipedia, `mdn` for MDN, plus `g` and `d`, so
there's no reason to add those.

## Customising

The palette is documented at the top of `vimium-c.css`. Two colours carry meaning rather than
decoration:

```css
/* mode indicator */
.HUD:not(.UI):after { background: #a9dc76 !important; }   /* lualine green */
.HUD:not(.UI)       { color: #11121a !important; }

/* link hints */
.LH, .D > .LH { background: #ff007c !important; color: #ffffff !important; }  /* flash.nvim */
```

Vimium C splits the file on marker comments: `#ui`, `#omni`, `#find`, `#find:host` and
`#find:selection`. Keep them. A marker can appear more than once and Vimium concatenates the
sections, so you can append your own `/* #ui */` block at the end to override anything above it
without touching the rest of the file.

`.HUD` is the mode indicator, but `.HUD.UI` is the find input. Rules meant for the badge use
`.HUD:not(.UI)` so typing a search query doesn't inherit the uppercasing.

`.HUD:after` paints the badge background, which leaves `::before` free for the glyph. That glyph
is a Nerd Font codepoint (`\e62b`), so without a Nerd Font installed you'll see an empty box.
Either drop the `::before` rule or swap the codepoint for an ordinary character.

To put the mode indicator back in the bottom-right corner, delete these two rules:

```css
.HUD, .TEE { left: 0; right: auto; }
.HUD.HL    { left: 0; right: auto; }
```

## Try it

`demo/index.html` is a practice page with links to hint at, fields for insert mode, repeated text
for find, and the keymap laid out next to it.

```sh
demo/serve.sh          # http://127.0.0.1:8732
```

It has to go over HTTP. Vimium C won't inject into `file://` URLs unless you turn on "Allow
access to file URLs" for the extension.

## Compatibility

Built and tested against Vimium C 2.12.2 on Chromium 151, and checked against 2.12.3. The options
page is the same across Chrome, Chromium, Edge and Firefox, so the install steps don't change.

The theme assumes a dark page background. Vimium C follows `prefers-color-scheme`, so its UI stays
dark whatever the site does. A Nerd Font is optional and only affects the mode-indicator glyph.

This is a theme and a config rather than a fork, so install
[Vimium C](https://github.com/gdh1995/vimium-c) first, from the
[Chrome Web Store](https://chromewebstore.google.com/detail/vimium-c-all-by-keyboard/hfjbmagddngcpeloejdejnfgbamkjaeg)
or [Firefox Add-ons](https://addons.mozilla.org/firefox/addon/vimium-c/).

## Known limits

These are Vimium C's, not this repo's.

Stock `gi` never badges. Focusing a field is element-local insert and Vimium keeps the HUD out of
it, which is why the keymap enters global insert on top: the field keeps focus, typing goes to
it, and one Escape drops the badge and the field together. With several fields on screen the
magenta picker markers and the badge show at the same time, Tab cycles, and the first real
keystroke dismisses the markers and types.

The cost of that chain: on a page with no fields at all, `gi` still enters insert mode, badge up
and keys passing to the page, where stock `gi` would only show "there is no input box". Escape
gets you out. Vimium offers no way to run a command only when `focusInput` found something,
because its field picker never reports back to the command chain.

The badge colour can't change per mode. The HUD is a single element holding a plain text node
with no per-mode class, so the same block carries "insert mode" and passing messages like
"open link in current tab".

Find highlights only the match you're on. Vimium C uses `window.find()`, so the remaining matches
aren't elements and no CSS can reach them. Tracked upstream in
[#277](https://github.com/gdh1995/vimium-c/issues/277) and
[#862](https://github.com/gdh1995/vimium-c/issues/862).

## Optional: wallpaper colours

Skip this unless you already run [Noctalia](https://github.com/noctalia-dev/noctalia-shell) v5
with matugen. If you do, the files in [`extras/noctalia/`](extras/noctalia/) rebuild the theme's
background colours from your wallpaper every time you change it. The green badge and the magenta hints stay the same.

Nothing else here needs it. `vimium-c.css` is complete on its own.

## Credits

- [gdh1995/vimium-c](https://github.com/gdh1995/vimium-c) for the extension.
- [uhs-robert/vimium-c-theme-generator](https://github.com/uhs-robert/vimium-c-theme-generator)
  for the Oasis CSS template this theme's structure came from.
- [flash.nvim](https://github.com/folke/flash.nvim) and
  [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) for the looks this borrows.
- [darukutsu/vimiumc-themes](https://github.com/darukutsu/vimiumc-themes) and
  [rose-pine/vimium-c](https://github.com/rose-pine/vimium-c) if this one isn't to your taste.

## License

[MIT](LICENSE).
