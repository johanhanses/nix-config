{ config, ... }:
{
  # Declarative Homebrew — CLI tools come from Nix; Homebrew is only for GUI
  # casks (and, later, Mac App Store apps) that can't be packaged reliably in Nix.
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "zap"; # remove anything not listed here
    };

    # taps are pinned via nix-homebrew (mutableTaps = false).
    taps = builtins.attrNames config.nix-homebrew.taps;

    # Exception to the CLI-from-Nix rule: macOS ties notification permission to
    # the app bundle path, and the nix store path changes every update, so the
    # nix build never keeps its grant (notifications get dropped silently).
    brews = [
      "terminal-notifier"
      # YubiKey SSH: Apple's /usr/bin/ssh can't use FIDO2 security keys
      # (ed25519-sk), Homebrew's can; /opt/homebrew/bin is ahead of /usr/bin
      # on PATH, so this one wins. ykman manages the key itself.
      "openssh"
      "ykman"
    ];

    casks = [
      "1password"
      "tailscale-app"
      "badgeify"
      "swiftbar" # menu-bar PR review count (plugin: shared/swiftbar, modules/home/swiftbar.nix)
      "claude"
      "codex"
      "codex-app"
      "wispr-flow"
      "mattermost"
      "element" # Matrix client
      "sable" # Matrix client (trial, Dec 2026)
      {
        name = "microsoft-teams";
        greedy = true; # cask is marked auto_updates, so brew skips it; its own updater is not installed
      }
      "docker-desktop"
      "obsidian"
      "google-chrome"
      "firefox"
      "brave-browser"
      "helium-browser" # trying out (helium.computer)
      "ghostty"
    ];

    # Mac App Store apps (App Store signed in; IDs confirmed on-device via `mas list`).
    # Moom Classic (419330170) is NOT here — not owned on this Apple ID; it's
    # installed from the Many Tricks direct download instead (see SETUP.md).
    masApps = {
      "Amphetamine" = 937984704;
      "RunCat" = 1429033973;
      "TabBack for Safari" = 1660506599;
      "uBlock Origin Lite" = 6745342698;
      "Darker - Dark Mode for Safari" = 1637413102;
      "Pages" = 361309726; # unified ID; old Mac-only 409201541 is gone
      "Numbers" = 361304891; # unified ID; old Mac-only 409203825 is gone
      "Keynote" = 361285480; # unified ID
    };
  };
}
