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
- **Theming**: Starship everywhere, as Omarchy 4.5 ships it (Dec 2026):
  `themes/starship/colors.toml` at tag `v4.5.0` of basecamp/omarchy (the theme
  is not on Omarchy's master/dev). Apple-style neutrals (fg `#f5f5f7`, muted
  `#8e8e93`, selection `#3a3a3c`) on `#1c1c1e`, red `#ff5f4a`, blue `#8fb8de`,
  and amber `#ff9f0a` as the accent. **It has no true green**: its `green` slot
  is the same amber, so ANSI green, delta additions and Herdr's green are amber
  by design. Dark only, with **no light variant**: the terminal looks the same
  in light and dark macOS appearance, and nothing watches for appearance
  changes (the `theme-watch` agent and the Terminal.app profiles are gone). The
  font is a separate axis: **Cascadia Mono Nerd Font** (see below). Background
  lightness has driven every past rejection, so record it: `#1c1c1e` sits at
  L* 10.3, about as dark as `#1a1b26` (L* 10.1), which was rejected as too dark,
  and well below the 15.4-17.9 band that held before. The user chose it
  knowingly; if it gets rejected, lightness is the first suspect. GitHub's
  `#0d1117` (L* 5.0) was also rejected; Solitude's `#101315` (L* 5.7) and
  Gruvbox's `#282828` (L* 16.1, the theme before this one) came before.
  Canonical hex values live in `shared/ghostty/themes/starship` (Omarchy's
  ghostty template rendered verbatim); the btop theme is Omarchy's btop template
  rendered the same way, and nvim's palette is Omarchy's neovim template
  (`omacom/aether.nvim`, branch v3) filled the same way. The tmux theme, the
  Mattermost palette in `theme-sync`, the delta styles in `git.nix` and the
  Herdr accents in `shared/herdr/config.toml` mirror the palette and must be
  kept in sync. In tmux the accent is amber, so the prefix/zoom signal is red.
  Most CLI tools inherit the terminal's ANSI palette. `theme-sync` is a one-shot
  apply (btop.conf, tmux, Mattermost push), run by hand or by tmux prefix+r;
  `browser-theme-install` seeds Chrome and Brave with the background colour, as
  Omarchy does, and pins them dark (browsers must be quit). When adding a themed
  tool, wire it to Starship only. To render another Omarchy theme, fill
  `default/themed/*.tpl` from that tag with the theme's `colors.toml`
  (`selection_background` defaults to `selection`, `selection_foreground` to
  `bright_foreground`).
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
