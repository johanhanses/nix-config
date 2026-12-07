{ config, lib, ... }:
let
  # The Starship theme as Rex stores it: imported in Rex's Settings from
  # shared/ghostty/themes/starship, then read back out of the defaults domain.
  # Rex generates the 256-colour extension (paletteBase) itself on import, so
  # re-import from the Ghostty file after a palette change and re-export,
  # rather than hand-editing this JSON.
  customThemes = ../../shared/rex/custom-themes.json;
  starshipID = "custom-CCA63530-6BF0-408F-BDBC-0C0E9C3A83E8";
in
{
  # Rex (superlogical.com/rex) — terminal + multiplexer, trialled as a
  # replacement for Ghostty + Herdr. The app is a manual install that updates
  # itself (no cask); its CLI is put on PATH by shared/scripts/rex, and
  # shared/scripts/rex-seed creates one session per sesh session, locally or on
  # a remote host (-S surface).
  #
  # init.lua (keybindings, modes, actions, settings, agent resume rules) lives
  # in the repo, linked out-of-store so edits apply with `rex config reload`
  # (prefix+r) without a rebuild. Appearance (font, theme, sidebar) is not in
  # this file: Rex.app keeps it in the com.superlogical.rex defaults domain.
  xdg.configFile."rex/init.lua" = {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/Repos/github.com/johanhanses/nix-config/shared/rex/init.lua";
    force = true;
  };

  # Rex.app appearance, pinned (keys are undocumented; read them back with
  # `defaults read com.superlogical.rex` after changing a setting in the UI).
  # Dark only, like the rest of the theming: the light slot gets the same
  # Starship theme so macOS light appearance changes nothing.
  targets.darwin.defaults."com.superlogical.rex" = {
    "Workspace.darkThemeID" = starshipID;
    "Workspace.lightThemeID" = starshipID;
    "Workspace.interfaceStyle" = "useTheme";
    "Workspace.terminalFontName" = "CaskaydiaMono Nerd Font"; # same face as Ghostty (full-width NF cut)
    "Workspace.terminalFontPointSize" = 15.0;
    "Workspace.terminalCopyOnSelect" = true;
    "Workspace.terminalSmoothScrolling" = true;
    # No animated cursor trail (the shader makes the cursor fly between
    # positions instead of jumping).
    "Workspace.cursorShadersEnabled" = false;

    # Layout, set in the UI (Dec 2026). Window frames, last-focused session,
    # activity history and update state are left out on purpose: those are
    # app state, not preferences.
    "Workspace.sidebarPosition" = "left";
    "Workspace.sidebarCollapsed" = false;
    "Workspace.sidebarTextPointSize" = 14;
    "Workspace.activityGrouping" = "priority";
    "Workspace.tabStyle" = "horizontal";
    "Workspace.tabBarEdge" = "top";
    "Workspace.tabIconColorMode" = "activePanes";
    "Workspace.tabIconCount" = 1;
    "Workspace.tabIconTintMode" = "off";
    "Workspace.shellIconTheme" = "themedAlt";
    "Workspace.toolbarBehavior" = "alwaysShow";
    "Workspace.paneDensity" = "compact";
    "Workspace.inactivePaneFadeMode" = "both";
    "Workspace.usesStandardInactiveWindowPaneStyles" = true;
    "rex.agents.names-sessions" = false;
    "rex.server.automatic-restart-enabled" = true;
    "rex.server.block-plugin-reload-enabled" = false;
  };

  # The theme list is a data-typed preference (JSON bytes), which the attrset
  # above cannot express, so it is written raw. Rex reads it at launch.
  home.activation.rexCustomThemes = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run /usr/bin/defaults write com.superlogical.rex Workspace.customThemes \
      -data "$(/usr/bin/xxd -p ${customThemes} | /usr/bin/tr -d '\n')"
  '';
}
