function fish_prompt
    # Retain the return code color as white (no distinction)
    set -l retc white
    test $status = 0; and set retc white

    set -q __fish_git_prompt_showupstream
    or set -g __fish_git_prompt_showupstream auto

    function _nim_prompt_wrapper
        set retc $argv[1]
        set -l field_name $argv[2]
        set -l field_value $argv[3]

        set_color normal
        set_color white
        echo -n ' | '
        set_color -o white
        set_color normal
        test -n $field_name
        and echo -n $field_name:
        set_color white 
        echo -n $field_value
        set_color -o white
    end

    set_color white
    set_color -o white

    echo -n $USER
    set_color -o white
    echo -n '@'

    echo -n (prompt_hostname)
    set_color -o white
    echo -n :(prompt_pwd)
    set_color -o white

    # Date
    _nim_prompt_wrapper $retc '' (date +%X)

    # Vi-mode
    function fish_mode_prompt
    end

    if test "$fish_key_bindings" = fish_vi_key_bindings
            or test "$fish_key_bindings" = fish_hybrid_key_bindings
            set -l mode
            switch $fish_bind_mode
                    case default
                            set mode (set_color white)N
                    case insert
                            set mode (set_color white)I
                    case replace_one
                            set mode (set_color white)R
                    case replace
                            set mode (set_color white)R
                    case visual
                            set mode (set_color white)V
            end
            set mode $mode(set_color normal)
            _nim_prompt_wrapper $retc '' $mode
    end

    # Virtual Environment
    set -q VIRTUAL_ENV_DISABLE_PROMPT
    or set -g VIRTUAL_ENV_DISABLE_PROMPT true
    set -q VIRTUAL_ENV
    and _nim_prompt_wrapper $retc V (path basename "$VIRTUAL_ENV")

    # git
    set -l prompt_git (fish_git_prompt '%s')
    test -n "$prompt_git"
    and _nim_prompt_wrapper $retc G $prompt_git

    # Battery status
    type -q acpi
    and acpi -a 2>/dev/null | string match -rq off
    and _nim_prompt_wrapper $retc B (acpi -b | string match -v '*rate information unavailable*' | head -n1 | cut -d' ' -f 4-)

    # New line
    echo

    # Background jobs
    set_color normal

    for job in (jobs)
            set_color $retc
            echo -n '│ '
            set_color white
            echo $job
    end

    set_color normal
    set_color white
    set_color -o white
    echo -n 'λ '
    set_color normal
end
