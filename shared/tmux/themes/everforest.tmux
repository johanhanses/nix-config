# Everforest (Omarchy 4.5): one-accent status bar on the #2d353b ground.
# The accent (#7fbbb3) is the only tone: solid session pill, current window
# on a lifted-ground tint, other windows plain text, one neutral date/time pill.
# Red is a signal only: the session pill turns red while the prefix is held,
# and a zoomed window shows a red marker (the variable is still called ORANGE).
# Selection/copy-mode use the terminal's own selection colour.
# Needs a full-width Nerd Font (CaskaydiaMono Nerd Font) — the "NF Mono" variant squeezes caps.
# Glyphs are Nerd Font codepoints: derive variants with sed, never retype.

%hidden BG="#2d353b"
%hidden FG="#d3c6aa"
%hidden SURFACE="#3d484d"
%hidden MUTED="#9da9a0"
%hidden ACCENT="#7fbbb3"
%hidden TINT="#343f44"
%hidden ORANGE="#e67e80"
%hidden SEL="#3d484d"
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
