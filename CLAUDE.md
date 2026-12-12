# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

Personal nix-darwin + home-manager configuration for a single Apple Silicon Mac
(hostname **megamackan**, user **johanhanses**). One flake, one machine, no CI.

## Commands

There is no test suite or linter — a successful build is the validation.

```sh
# Validate (no sudo, always do this after editing .nix files)
darwin-rebuild build --flake .#megamackan        # alias: nrb

# Apply (needs sudo — let the user run this, e.g. via their `nrs` alias)
sudo darwin-rebuild switch --flake .#megamackan  # alias: nrs

# Bump nixpkgs/inputs, then rebuild + apply (commit the updated flake.lock)
nix flake update && nrs                          # alias: nup
```

Typical loop: edit under `modules/`, run `nrb`, then have the user apply with `nrs`.

## Architecture

`flake.nix` defines a single output, `darwinConfigurations.megamackan`, which pulls
together four layers:

- `hosts/megamackan/` — hostname + stateVersion, imports the darwin modules.
- `modules/darwin/` — system level: macOS defaults (`defaults.nix`), fonts and
  Determinate Nix wiring (`system.nix`), Homebrew casks/masApps (`homebrew.nix`,
  managed declaratively via nix-homebrew with pinned taps; casks auto-upgrade on switch).
- `modules/home/` — home-manager (entry: `default.nix`), one file per tool:
  zsh, git, tmux, cli (fzf/bat/eza/zoxide/gh/sesh), btop, neovim, herdr, and
  `packages.nix` for plain CLI packages. GUI apps go in `homebrew.nix`, CLI tools
  in `packages.nix`.
- `shared/` + `config/` — raw (non-Nix) config files shipped by the home modules
  via `xdg.configFile`/`home.file`: zsh init, tmux theme, sesh, scripts. `config/nvim` is a full lazy.nvim setup shipped wholesale;
  edit it directly (plugins pinned by `lazy-lock.json`), don't port it to Nix.
  `shared/herdr/config.toml` is linked out-of-store because Herdr writes to it
  itself; its UI changes show up in `git diff` (`herdr server reload-config`
  applies edits live). `herdr-seed` creates one Herdr workspace per sesh session.
  Rex (being trialled as the Ghostty + Herdr replacement) reads
  `shared/rex/init.lua`, also linked out-of-store (`rex config reload` applies
  it); its appearance lives in the `com.superlogical.rex` defaults domain, not
  in that file. `shared/scripts/rex` puts the app-bundled CLI on PATH and
  `rex-seed [-S HOST]` creates one Rex session per sesh session, locally or on
  a remote Rex host.

Constraints that aren't obvious from any single file:

- **Determinate Nix owns the daemon** — keep `nix.enable = false`; do not add
  nix-darwin's own Nix management.
- **Theming**: Everforest everywhere, as Omarchy 4.5 ships it (Dec 2026),
  chosen for eye strain: `themes/everforest/colors.toml` at tag `v4.5.0` of
  basecamp/omarchy. Warm beige text `#d3c6aa` on soft grey-green `#2d353b`,
  muted pastels (red `#e67e80`, green `#a7c080`, yellow `#dbbc7f`, aqua
  `#83c092`, purple `#d699b6`), accent `#7fbbb3`. Text contrast is a
  deliberate 7.4:1; keep it moderate (no near-white text, no near-black
  ground) when tweaking. Dark only, with **no light variant**: the terminal
  looks the same in light and dark macOS appearance, and nothing watches for
  appearance changes. The font is a separate axis: **Cascadia Mono Nerd Font**
  (see below). Background lightness has driven every past rejection, so record
  it: `#2d353b` sits at L* 21.7, lighter than anything kept before (the
  15.4-17.9 band held: Gruvbox `#282828` L* 16.1 lasted a week). Too dark was
  rejected repeatedly: Starship `#1c1c1e` (L* 10.3, the theme before this
  one), Tokyo Night `#1a1b26` (10.1), Solitude `#101315` (5.7), GitHub
  `#0d1117` (5.0). If Everforest gets rejected as washed out, Gruvbox is the
  fallback. Canonical hex values live in `shared/ghostty/themes/everforest`
  (Omarchy's ghostty template rendered verbatim, except ANSI 8 = Everforest's
  grey1 `#859289`, since Omarchy's muted `#475258` is near-invisible for
  comments/autosuggestions); the btop theme is Omarchy's btop template rendered
  the same way, and nvim uses `neanias/everforest-nvim` ("medium" background),
  which is what Omarchy ships for this theme instead of its aether template.
  The tmux theme, the Mattermost palette in `theme-sync`, the delta styles in
  `git.nix`, the Herdr accents in `shared/herdr/config.toml`, Rex's theme
  (`shared/rex/custom-themes.json`, imported in Rex from the ghostty file) and
  Sable's (`shared/sable/everforest.sable.css`, imported in Sable's settings)
  mirror the palette and must be kept in sync. In tmux the accent is
  `#7fbbb3`, so the prefix/zoom signal is red. Most CLI tools inherit the
  terminal's ANSI palette. `theme-sync` is a one-shot apply (btop.conf, tmux,
  Mattermost push), run by hand or by tmux prefix+r; `browser-theme-install`
  pins Chrome, Brave and Helium dark (browsers must be quit); their colours
  come from the theme extension `shared/browser-theme/everforest`, loaded once
  per browser via Load unpacked (a grey GM3 seed alone changes nothing visible:
  Helium's greyscale mode drops it, Brave ignores it, Chrome sync overwrites
  it). When adding a themed tool, wire it to
  Everforest only. To render another Omarchy theme, fill
  `default/themed/*.tpl` from that tag with the theme's `colors.toml`
  (`selection_background` defaults to `selection`, `selection_foreground` to
  `bright_foreground`), and check the theme's own dir for overrides (e.g. its
  `neovim.lua`).
- **Font**: Cascadia Mono Nerd Font (family "CaskaydiaMono Nerd Font",
  `nerd-fonts.caskaydia-mono` in `system.nix`; the full-width NF cut, never
  "NF Mono", which squeezes powerline caps), Regular (Nov 2026; Omarchy's former
  default). It has no Medium: the next step up is SemiBold. JetBrains Mono NF
  (the previous font, at Medium), Monaspace Neon NF (copied out of
  `pkgs.monaspace` so its ~600 other files don't flood the font menus) and
  `maple-mono.NF` stay installed for quick switching. The weight lives in the
  ghostty *theme* file (`font-style`), never in `shared/ghostty/config`. Theme
  and font are independent axes here.
- **Agent workflow**: always validate with `nrb` before asking the user to apply with
  `nrs`. The tmux theme file (`shared/tmux/themes/`) embeds Nerd Font powerline glyphs
  that are destroyed by rewriting the file — derive new variants via `sed` (or a
  byte-preserving script) from the existing one, never retype them. `drift-check`
  (`shared/scripts/`) reports brew/mas installs and stray binaries not declared in the
  flake — anything it flags gets zapped or orphaned on the next switch.
- `secrets/` is gitignored and intentionally empty in the repo; secrets are restored
  from backup manually (see SETUP.md). Never commit anything under it.
- `home.stateVersion` / `system.stateVersion` must not be changed.

SETUP.md documents the one-time bootstrap of a fresh machine and the manual
(non-declarative) steps; it rarely matters for day-to-day edits.
