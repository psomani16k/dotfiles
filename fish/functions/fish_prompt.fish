function fish_prompt
    set -l last_status $status

    # Sets _prompt_dir, _prompt_git and _prompt_info (background, text)
    _prompt_dms_colors

    echo

    # -- Directory segment --
    set_color $_prompt_dir[1]
    echo -n 
    set_color $_prompt_dir[2] --background $_prompt_dir[1]
    echo -n " $(prompt_pwd) "
    set -l prev $_prompt_dir[1]

    # -- Git branch segment (conditional) --
    set -l branch (command git branch --show-current 2>/dev/null)
    if test -n "$branch"
        set_color $prev --background $_prompt_git[1]
        echo -n 
        set_color $_prompt_git[2] --background $_prompt_git[1]
        echo -n "  $branch "
        set prev $_prompt_git[1]
    end

    # -- Zellij session/tab segment, or the time --
    set_color $prev --background $_prompt_info[1]
    echo -n 
    set_color $_prompt_info[2] --background $_prompt_info[1]
    if set -q ZELLIJ_SESSION_NAME
        # dump-layout is upstream; the focused tab is marked with focus=true
        set -l tab_name (zellij action dump-layout 2>/dev/null \
            | string match -r '^\s*tab .*focus=true' \
            | string match -rg 'name="([^"]*)"')[1]
        echo -n "  $ZELLIJ_SESSION_NAME/$tab_name "
    else
        echo -n "  $(date +%H:%M) "
    end
    set_color normal
    set_color $_prompt_info[1]
    echo -n 

    # -- Character prompt --
    echo
    if test $last_status -eq 0
        set_color $_prompt_git[1]
    else
        set_color red
    end
    echo -n '❯ '
    set_color normal
end

function fish_mode_prompt
end
