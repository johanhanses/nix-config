{ ... }:
{
  # Starship prompt (the prompt tool; unrelated to the old Omarchy colour theme
  # of the same name). Info-rich layout, Dec 2026: path, branch with
  # ahead/behind/staged counts, language versions only where a project uses
  # them, the Kubernetes context, how long a slow command took, and the time on
  # the right. Colours are ANSI names, so they follow the terminal palette
  # (shared/ghostty/themes/everforest). Glyphs need the Nerd Font.
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      add_newline = false;
      format = "$directory$git_branch$git_status$nodejs$python$kubernetes$cmd_duration$line_break$character";
      right_format = "$time";

      directory = {
        style = "bold blue";
        truncation_length = 3;
        truncate_to_repo = true;
        read_only = " ";
      };

      git_branch = {
        symbol = " ";
        style = "bold purple";
        format = "[$symbol$branch]($style) ";
      };

      git_status = {
        style = "yellow";
        format = "([$all_status$ahead_behind]($style) )";
        ahead = "⇡\${count}";
        behind = "⇣\${count}";
        diverged = "⇡\${ahead_count}⇣\${behind_count}";
        staged = "+\${count}";
        modified = "!\${count}";
        untracked = "?\${count}";
        deleted = "✘\${count}";
        renamed = "»\${count}";
        stashed = "≡\${count}";
        conflicted = "=\${count}";
      };

      nodejs = {
        symbol = " ";
        style = "green";
        format = "[$symbol($version)]($style) ";
      };

      python = {
        symbol = " ";
        style = "yellow";
        format = "[$symbol$pyenv_prefix($version)( \\($virtualenv\\))]($style) ";
      };

      kubernetes = {
        disabled = false;
        symbol = "⎈ ";
        style = "cyan";
        format = "[$symbol$context( \\($namespace\\))]($style) ";
      };

      cmd_duration = {
        min_time = 2000;
        style = "yellow";
        format = "[ $duration]($style) ";
      };

      time = {
        disabled = false;
        style = "bright-black";
        time_format = "%H:%M:%S";
        format = "[$time]($style)";
      };

      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
      };
    };
  };
}
