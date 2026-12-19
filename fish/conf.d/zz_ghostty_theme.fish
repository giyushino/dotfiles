# In Ghostty, use ANSI palette colors so the Ghostty theme controls everything.
# (Loads after fish_frozen_theme.fish, which sets hard-coded hex colors.)
status is-interactive; or return
test "$TERM_PROGRAM" = ghostty; or return

set -g fish_color_autosuggestion brblack
set -g fish_color_command blue
set -g fish_color_comment yellow
set -g fish_color_end magenta
set -g fish_color_error red
set -g fish_color_escape cyan
set -g fish_color_operator cyan
set -g fish_color_param cyan
set -g fish_color_quote green
set -g fish_color_redirection magenta
set -g fish_pager_color_description yellow
