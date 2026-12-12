# Only terminal palette colors, so fish follows the DMS wallpaper theme.
# DMS fills cyan/blue with the wallpaper accent. Its magenta is too dark for text.

# Syntax Highlighting Colors
set -g fish_color_normal normal
set -g fish_color_command cyan
set -g fish_color_keyword blue
set -g fish_color_quote yellow
set -g fish_color_redirection blue
set -g fish_color_end blue
set -g fish_color_error red
set -g fish_color_param normal
set -g fish_color_option normal
set -g fish_color_comment normal --dim
set -g fish_color_selection --background=brblack
set -g fish_color_search_match --background=brblack
set -g fish_color_operator blue
set -g fish_color_escape brcyan
set -g fish_color_autosuggestion normal --dim

# Completion Pager Colors
set -g fish_pager_color_progress normal --dim
set -g fish_pager_color_prefix cyan --bold
set -g fish_pager_color_completion normal
set -g fish_pager_color_description normal --dim
set -g fish_pager_color_selected_background --background=brblack
