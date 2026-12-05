# Starship (Omarchy 4.5): one-accent status bar on the #1c1c1e ground.
# Amber is the only tone: solid session pill, current window on a
# lifted-ground tint, other windows plain text, one neutral date/time pill.
# Red is a signal only: the session pill turns red while the prefix is held,
# and a zoomed window shows a red marker (the variable is still called ORANGE,
# since amber is already the accent).
# Selection/copy-mode use the terminal's own selection colour.
# Needs a full-width Nerd Font (CaskaydiaMono Nerd Font) — the "NF Mono" variant squeezes caps.
# Glyphs are Nerd Font codepoints: derive variants with sed, never retype.

%hidden BG="#1c1c1e"
%hidden FG="#f5f5f7"
%hidden SURFACE="#3a3a3c"
%hidden MUTED="#8e8e93"
%hidden ACCENT="#ff9f0a"
%hidden TINT="#2c2c2e"
%hidden ORANGE="#ff5f4a"
%hidden SEL="#3a3a3c"
%hidden LEAD="#{?client_prefix,${ORANGE},${ACCENT}}"

set -g status on
set -g status-position bottom
set -g status-interval 5
set -g status-justify left
set -g status-left-length 200
set -g status-right-length 200
set -g status-style "bg=${BG},fg=${FG}"

set -g status-left "#[fg=${LEAD},bg=${BG}]#[fg=${BG},bg=${LEAD},bold] #S#[fg=${LEAD},bg=${BG},nobold]  "

set -g window-status-separator " "
set -g window-status-format         "#[fg=${MUTED},bg=${BG},bold] #I #[nobold]#W#{?window_zoomed_flag,#[fg=${ORANGE}] ,} "
set -g window-status-current-format "#[fg=${TINT},bg=${BG}]#[fg=${ACCENT},bg=${TINT},bold]#I #[fg=${FG}]#W#{?window_zoomed_flag,#[fg=${ORANGE}] ,}#[fg=${TINT},bg=${BG},nobold]"

set -g status-right "#[fg=${SURFACE},bg=${BG}]#[fg=${FG},bg=${SURFACE}]%a %d %b #[fg=${MUTED}]· #[fg=${FG},bold]%H:%M#[fg=${SURFACE},bg=${BG},nobold]"

set -g pane-border-style        "fg=${SURFACE}"
set -g pane-active-border-style "fg=${ACCENT}"
set -g message-style         "bg=${SURFACE},fg=${FG}"
set -g message-command-style "bg=${SURFACE},fg=${ACCENT}"
set -g mode-style "bg=${SEL},fg=${FG}"
