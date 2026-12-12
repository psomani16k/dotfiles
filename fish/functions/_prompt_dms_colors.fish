function _prompt_dms_colors --description 'Load prompt colors from the DMS wallpaper palette'
    set -l file ~/.cache/dms/dms-colors.json
    set -l mtime (path mtime -- $file 2>/dev/null; or echo none)

    # Only re-read the palette when DMS has rewritten it
    test "$mtime" = "$_prompt_colors_mtime"; and return
    set -g _prompt_colors_mtime $mtime

    # Fallback: terminal palette. Each entry is background then text.
    set -g _prompt_dir cyan black
    set -g _prompt_git blue black
    set -g _prompt_info brblack white

    test "$mtime" = none; and return
    set -l json (string collect <$file)
    set -l mode (string match -rg '"mode":\s*"(dark|light)"' -- $json)
    set -l palette (string match -rg '"'$mode'":\s*\{([^{}]*"on_tertiary"[^{}]*)\}' -- $json | string collect)

    set -l c
    for role in secondary on_secondary tertiary on_tertiary surface surface_variant on_surface_variant
        set -a c (string match -rg '"'$role'":\s*"#([0-9a-fA-F]{6})"' -- $palette)
    end
    test (count $c) -eq 7; or return

    # Soften tertiary toward the surface so the segments step down in brightness
    set -l mid
    for i in 1 3 5
        set -l a (string sub -s $i -l 2 -- $c[3])
        set -l b (string sub -s $i -l 2 -- $c[5])
        set -a mid (printf %02x (math "round(0x$a * 0.75 + 0x$b * 0.25)"))
    end

    set -g _prompt_dir $c[1] $c[2]
    set -g _prompt_git (string join '' $mid) $c[4]
    set -g _prompt_info $c[6] $c[7]
end
