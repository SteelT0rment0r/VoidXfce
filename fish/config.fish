
# Fish shell configuration
# https://fishshell.com/docs/current/

if status is-interactive
    # Disable greeting
    set -g fish_greeting

    # Useful defaults
    set -gx EDITOR nvim
    set -gx VISUAL nvim
    set -gx PAGER less

    # User-local binaries
    fish_add_path -g ~/.local/bin

    # Undesirable Child prompt
    function fish_prompt
        set -l pcolor a5b9fe
        set -l mcolor 75757a
        set_color --bold $pcolor
        printf 'Undesirable Child'
        set_color normal
        set_color $mcolor
        printf ' --> '
        set_color normal
    end

    # Neon/vibrant syntax highlighting colors
    set -g fish_color_normal brwhite
    set -g fish_color_command brcyan --bold
    set -g fish_color_keyword brmagenta --bold
    set -g fish_color_quote bryellow
    set -g fish_color_redirection brgreen
    set -g fish_color_end brblue
    set -g fish_color_error brred --bold
    set -g fish_color_param brmagenta
    set -g fish_color_comment brblack
    set -g fish_color_selection --background=brblue
    set -g fish_color_search_match --background=brmagenta
    set -g fish_color_operator brgreen
    set -g fish_color_escape brcyan
    set -g fish_color_autosuggestion brblack
    set -g fish_color_cwd brgreen --bold
    set -g fish_color_cwd_root brred --bold
    set -g fish_color_valid_path --underline
    set -g fish_pager_color_completion brwhite
    set -g fish_pager_color_description bryellow
    set -g fish_pager_color_prefix brcyan --bold --underline
    set -g fish_pager_color_progress brwhite --background=brmagenta
    set -g fish_pager_color_selected_background --background=brblue

    # Palette extras (previously supplied by the DMS color hook)
    set -g fish_color_user '#c4d0fe'
    set -g fish_color_host '#a5b9fe'
    set -g fish_color_host_remote '#ecd0ff'
    set -g fish_color_status '#ff716c'
    set -g fish_color_cancel '#ff716c'
    set -g fish_color_option '#ecd0ff'
    set -g fish_pager_color_selected_prefix '#a5b9fe' --bold
    set -g fish_pager_color_selected_completion '#faf8fe'
    set -g fish_pager_color_selected_description '#c4d0fe'

    # eza aliases
    function ls
        eza --icons --group-directories-first $argv
    end

    function ll
        eza -lah --icons --group-directories-first $argv
    end

    function la
        eza -a --icons --group-directories-first $argv
    end
    function lt
        eza --tree --icons --level=2 $argv
    end
end

