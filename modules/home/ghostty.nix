{ ... }:
{
  # Ghostty itself is a Homebrew cask (GUI app); this ships its config.
  # One theme (Starship) regardless of macOS appearance.
  xdg.configFile = {
    "ghostty/config".source = ../../shared/ghostty/config;
    "ghostty/themes/starship".source = ../../shared/ghostty/themes/starship;
  };
}
