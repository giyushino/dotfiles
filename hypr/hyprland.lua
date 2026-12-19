-- Hyprland Lua config — ported from hyprland.conf (for Hyprland >= 0.55).
-- Refer to the wiki: https://wiki.hypr.land/Configuring/Start/
-- NOTE: when this file exists, Hyprland 0.55+ loads it INSTEAD of hyprland.conf.
--       Hyprland 0.54 and older ignore it and keep using the .conf, so it is
--       safe to keep both during the transition.

------------------
---- COLORS ------
------------------
-- Color theme lives in colors.lua (replaces the old `source = colors.conf`).
local colors = require("colors")

---------------------
---- POWER / GPU ----
---------------------
-- Checked once at startup: on battery, render on the Intel iGPU only so the
-- RTX 4070 can sleep (HDMI-A-1 and DP-3 are wired to it and won't work then).
-- Plugged in (barrel or USB-C), use both GPUs so external monitors work.
local function read_line(path)
    local f = io.open(path)
    if not f then return nil end
    local v = f:read("l")
    f:close()
    return v
end

local on_battery = read_line("/sys/class/power_supply/BAT0/status") == "Discharging"
-- saver: on battery, or forced on AC with `power-saver on` (SUPER + SHIFT + P)
local saver = on_battery or read_line(os.getenv("HOME") .. "/.local/state/power-saver/forced") == "1"

if on_battery then
    -- resolve by PCI address since cardN numbering can change between boots
    local p = io.popen("readlink -f /dev/dri/by-path/pci-0000:00:02.0-card")
    local igpu = p and p:read("l")
    if p then p:close() end
    if igpu and igpu ~= "" then
        hl.env("AQ_DRM_DEVICES", igpu)
    end
    -- stop libglvnd from loading the NVIDIA EGL driver, which opens the
    -- dGPU and keeps it awake (Vulkan/GLX apps under prime-run still use it)
    hl.env("__EGL_VENDOR_LIBRARY_FILENAMES", "/usr/share/glvnd/egl_vendor.d/50_mesa.json")
end

------------------
---- MONITORS ----
------------------
-- See https://wiki.hypr.land/Configuring/Basics/Monitors/

-- main laptop display: 60Hz on battery, 240Hz plugged in
hl.monitor({ output = "eDP-1",    mode = saver and "2560x1600@60.0" or "2560x1600@240.0", position = "0x0", scale = 1.0 })
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60.0",  position = "2560x0", scale = 1.0 })
-- vertically below
-- hl.monitor({ output = "DP-3", mode = "1920x1080@60.0", position = "0x1600", transform = 2, scale = 1.0 })
-- to the right
hl.monitor({ output = "DP-3", mode = "1920x1080@60.0", position = "2560x0", transform = 1, scale = 1.0 })


-- Other layouts kept for reference:
-- hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60.0", position = "0x0",   scale = 1.0 })
-- hl.monitor({ output = "eDP-1",    mode = "1920x1080@60.0", position = "0x0",   scale = 1.0, mirror = "HDMI-A-1" })
-- hl.monitor({ output = "DP-1",     mode = "1920x1080@60.0", position = "0x-1080", scale = 1.0 })

---------------------
---- MY PROGRAMS ----
---------------------
local terminal    = "kitty"
local fileManager = "nemo"
local menu        = "fuzzel"

-------------------
---- AUTOSTART ----
-------------------
-- See https://wiki.hypr.land/Configuring/Basics/Autostart/
hl.on("hyprland.start", function()
    hl.exec_cmd("firefox")
    hl.exec_cmd("kitty")
    hl.exec_cmd("sleep 1 && hyprpaper --config ~/.config/hypr/hyprpaper.conf")
    hl.exec_cmd("~/.config/hypr/power-watch.sh")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("GTK_THEME", "Adwaita-dark")

-----------------------
---- LOOK AND FEEL ----
-----------------------
hl.config({
    general = {
        gaps_in  = 4,
        gaps_out = 10,

        border_size = 2,

        col = {
            active_border   = { colors = { colors.accent, colors.accent_alt }, angle = 45 },
            inactive_border = colors.inactive_border,
        },

        resize_on_border = false,
        allow_tearing    = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 0,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = not saver,
            range        = 4,
            render_power = 3,
            color        = colors.shadow,
        },

        blur = {
            enabled  = not saver,
            size     = 4,
            passes   = 2,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        -- pseudotile     = true, -- bound to SUPER + P below
        preserve_split = true, -- you probably want this
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo   = true,
    },
})

-- Bezier curves (ported from `bezier = ...`)
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}   } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}   } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}      } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1.0} } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}    } })

-- Animations (ported from `animation = ...`)
hl.animation({ leaf = "global",        enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

---------------
---- INPUT ----
---------------
hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "ctrl:nocaps",
        kb_rules   = "",

        follow_mouse = 1,
        sensitivity  = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false,
            disable_while_typing = true,
        },
    },
})

-- Workspace swipe gesture (ported from `gesture = 3, horizontal, workspace, ...`).
-- NOTE: the old `gestures { workspace_swipe_distance = 300, ... }` block does NOT
-- carry over — gesture tuning moved to the hl.gesture() system in the rewrite.
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/ to re-tune.
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
-- hl.gesture({ fingers = 3, direction = "up", action = function() hl.exec_cmd("kitty") end })

-- Example per-device config
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})

---------------------
---- KEYBINDINGS ----
---------------------
local mainMod = "SUPER" -- "Windows" key

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exit())            -- consider `hyprshutdown` instead; see wiki warning
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())                 -- dwindle
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("~/.local/bin/power-saver toggle"))
hl.bind(mainMod .. " + N", hl.dsp.layout("togglesplit"))           -- dwindle
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Workspaces: mainMod + [0-9] to switch, + SHIFT to move window (10 maps to key 0)
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Resize active window (repeating)
-- hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.resize({ x = 10,  y = 0,   relative = true }), { repeating = true })
-- hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.resize({ x = -10, y = 0,   relative = true }), { repeating = true })
-- hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.resize({ x = 0,   y = -10, relative = true }), { repeating = true })
-- hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.resize({ x = 0,   y = 10,  relative = true }), { repeating = true })

-- Move window in a direction (CTRL + SHIFT + arrows)
hl.bind("CTRL + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind("CTRL + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind("CTRL + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind("CTRL + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))

-- Nudge floating window by pixels (repeating)
hl.bind("CTRL + SHIFT + h", hl.dsp.window.move({ x = -30, y = 0,  relative = true }), { repeating = true })
hl.bind("CTRL + SHIFT + l", hl.dsp.window.move({ x = 30,  y = 0,  relative = true }), { repeating = true })
hl.bind("CTRL + SHIFT + k", hl.dsp.window.move({ x = 0,   y = -30, relative = true }), { repeating = true })
hl.bind("CTRL + SHIFT + j", hl.dsp.window.move({ x = 0,   y = 30,  relative = true }), { repeating = true })

-- App launchers / misc
hl.bind("CTRL + SHIFT + Q", hl.dsp.exec_cmd("ghostty"))
hl.bind(mainMod .. " + K",  hl.dsp.exec_cmd("discord"))
-- hl.bind(mainMod .. " + D",  hl.dsp.exec_cmd("emote"))
hl.bind(mainMod .. " + W",  hl.dsp.exec_cmd("pgrep waybar && pkill waybar || waybar"))

-- Float + resize to exact 1280x720
hl.bind("CTRL + SHIFT + F", function()
    hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
    hl.dispatch(hl.dsp.window.resize({ x = 1280, y = 720 })) -- absolute size (no `relative`)
end)

-- Screenshot region -> clipboard + saved file (exec_cmd already runs `sh -c`)
hl.bind("CTRL + SHIFT + S", hl.dsp.exec_cmd(
    [[dir="$HOME/Downloads/screenshots"; mkdir -p "$dir"; ]] ..
    [[geom="$(slurp -b 00000000 -c 00000000)"; ]] ..
    [[grim -g "$geom" - | tee "$dir/$(date +%F-%H-%M-%S).png" | wl-copy]]
))

-- Move current workspace to monitor 2
hl.bind("CTRL + ALT + " .. mainMod .. " + SHIFT + 2", hl.dsp.workspace.move({ monitor = 2 }))

-- Switch workspaces with CTRL + arrows
hl.bind("CTRL + right", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("CTRL + left",  hl.dsp.focus({ workspace = "e-1" }))

-- Laptop multimedia keys (locked = work on lockscreen; repeating = key-repeat)
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"),  { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),  { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl s 10%+"),                       { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"),                       { locked = true, repeating = true })

-- Media control (requires playerctl)
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- Brightness / asusctl function keys
-- hl.bind("F8", hl.dsp.exec_cmd("brightnessctl set +5%"))
-- hl.bind("F7", hl.dsp.exec_cmd("brightnessctl set 5%-"))
-- hl.bind("F2", hl.dsp.exec_cmd("asusctl -p"))
-- hl.bind("F3", hl.dsp.exec_cmd("asusctl -n"))
-- hl.bind("F4", hl.dsp.exec_cmd("asusctl profile -P quiet"))
-- hl.bind("F5", hl.dsp.exec_cmd("asusctl profile -n"))

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------
-- opacity is a STRING: "active inactive" (or single value). border_size is an int.
-- Ignore maximize events (fixes new tiles maximizing on open since Hyprland 0.56)
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})
hl.window_rule({ match = { class = "^(Zathura)$" }, opacity = "0.9 0.9" })
hl.window_rule({ match = { class = "^(sioyek)$" },  opacity = "0.9 0.9" })
-- hl.window_rule({ match = { class = "^(firefox)$" }, opacity = "1" })
hl.window_rule({ match = { class = "^(Code)$" },    opacity = "0.95" })
hl.window_rule({ match = { class = "^(nemo)$" },    opacity = "0.9" })
-- hl.window_rule({ match = { class = "^(discord)$" }, opacity = "0.9" })
hl.window_rule({ match = { class = "^(waybar)$" },  border_size = 0 })

