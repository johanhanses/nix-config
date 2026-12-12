{ ... }:
{
  # Ghostty itself is a Homebrew cask (GUI app); this ships its config.
  # One theme (Everforest) regardless of macOS appearance.
  xdg.configFile = {
    "ghostty/config".source = ../../shared/ghostty/config;
    "ghostty/themes/everforest".source = ../../shared/ghostty/themes/everforest;
  };
}
