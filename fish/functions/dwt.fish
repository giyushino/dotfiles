# Toggle Hyprland's "disable touchpad while typing". `dwt on`, `dwt off`, or
# `dwt` to flip it. Runtime only: a Hyprland reload goes back to the config.
function dwt
    set -l cur (hyprctl getoption input:touchpad:disable_while_typing | string match -rg 'bool: (\w+)')
    switch "$argv[1]"
        case on
            set new true
        case off
            set new false
        case ''
            test "$cur" = true; and set new false; or set new true
        case '*'
            echo "usage: dwt [on|off]" >&2
            return 1
    end
    hyprctl -q eval "hl.config({ input = { touchpad = { disable_while_typing = $new } } })"
    and echo "touchpad disabled while typing: $new"
end
