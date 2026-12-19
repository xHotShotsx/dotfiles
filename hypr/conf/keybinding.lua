-- 🪟 CORE SYSTEM & WINDOW CONTROLS
hl.bind("CTRL + ALT + T", hl.dsp.exec_cmd("kitty")) -- Swap "kitty" if you use another terminal
hl.bind("ALT + F4", hl.dsp.window.close())
hl.bind("SUPER + SHIFT + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + SHIFT + M", hl.dsp.exit())
hl.bind("SUPER + P", hl.dsp.window.pseudo())
hl.bind("SUPER + J", hl.dsp.layout("togglesplit"))
hl.bind("SUPER + SHIFT + B", function()
    hl.dispatch(hl.dsp.exec_cmd("killall -USR1 waybar"))
end)
hl.bind("SUPER + ALT + CTRL + B", function()
    hl.dispatch(hl.dsp.exec_cmd("hyprctl reload"))
end)
-- Press SUPER + S to hide (minimize) the active window into the minimized scratching pool
hl.bind("SUPER + SHIFT + ALT + D", function()
    hl.dispatch(hl.dsp.window.move({ workspace = "special:minimized" }))
end)

-- Press SUPER + A to toggle the minimized window layer right back on screen!
hl.bind("SUPER + ALT + D", function()
    hl.dispatch(hl.dsp.workspace.toggle_special("minimized"))
end)

hl.bind("ALT + F4 + RETURN", hl.dsp.exec_cmd("poweroff"))
hl.bind("CTRL + ALT + R", hl.dsp.exec_cmd("reboot"))
hl.bind("SUPER + A", hl.dsp.exec_cmd("hyprctl hypr-autoscroll toggle"), {
  description = "Toggle middle-button autoscroll",
})
hl.bind("SUPER + V", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"), {
  description = "Toggle Noctalia clipboard",
})
hl.bind("SUPER + W", hl.dsp.exec_cmd("noctalia msg panel-toggle tadomika_ari/w-engine:w-engine-panel"))

-- 🎯 TARGETING YOUR PERFORMANCE GAMEMODE TOGGLE
if toggle_gamemode then
    hl.bind("SUPER + F1", toggle_gamemode)
end

-- 🗔 FOCUS DIRECTIONS (Super + Arrow Keys)
hl.bind("SUPER + Left",  hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + Right", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + Up",    hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + Down",  hl.dsp.focus({ direction = "down" }))

for i = 1, 10 do
    local key = tostring(i % 10)
    local ws  = tostring(i)

    hl.bind("SUPER + " .. key,         hl.dsp.focus({ workspace = ws, on_current_monitor = true }))
    hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = ws }))
end

-- 🖱️ FIXED MOUSE DRAGGING & RESIZING
-- Standard hl.bind handles mouse operations by declaring the { mouse = true } parameter block!
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- 🌐 MULTI-LANGUAGE KEYBOARD TOGGLE
local KB = "steelseries-steelseries-apex-pro-tkl"

hl.bind("SUPER + SPACE", function()
    hl.dispatch(hl.dsp.exec_cmd("hyprctl switchxkblayout " .. KB .. " next"))
end)

-- optional: keycode variant of Alt+Shift, test with the Super+Space one in place
-- hl.bind("ALT + code:50", function()
--     hl.dispatch(hl.dsp.exec_cmd("hyprctl switchxkblayout " .. KB .. " next"))
-- end, { release = true })

-- 🔊 MULTIMEDIA KEYS (Audio & Brightness controls)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl set +5%"), { locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { locked = true })

-- 🎵 MEDIA TRACK CONTROLS (Requires playerctl tool installed)
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- 🌐 THE EXPLICIT LUA MULTI-LANGUAGE LAYOUT ROUTER
-- Define your polyglot array in the exact target order (0-indexed for Hyprland's engine)
local layouts = { "gb", "ara", "ru", "gr" }
local current_layout_index = 0 -- Starts at 'gb'

-- MISC.
hl.bind("SUPER + F12", hl.dsp.exec_cmd("hyprshot -m region -m active --clipboard-only"))
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))
hl.bind("ALT + SPACE", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock"), { locked = true })
hl.bind("SUPER + E", hl.dsp.exec_cmd("thunar"))
hl.bind("SUPER + I", hl.dsp.exec_cmd("noctalia msg settings-toggle"))
hl.bind("SUPER + B", hl.dsp.exec_cmd("librewolf"))
hl.bind("SUPER + D", hl.dsp.exec_cmd("discord"))
hl.bind("SUPER + O", hl.dsp.exec_cmd("obsidian"))
hl.bind("SUPER + M", hl.dsp.exec_cmd("mpv"))
hl.bind("SUPER + S", hl.dsp.exec_cmd("./signal-desktop.AppImage"))
hl.bind("SUPER + SHIFT + G", hl.dsp.exec_cmd("librewolf -P google --no-remote"))
hl.bind("CTRL + SHIFT + ESCAPE", hl.dsp.exec_cmd("plasma-systemmonitor"))
hl.bind("SUPER + T", hl.dsp.exec_cmd("Telegram"))
hl.bind("SUPER + CTRL + S", hl.dsp.exec_cmd("Downloads/./superstrike"))
hl.bind("SUPER + P", hl.dsp.exec_cmd("pwsp-gui"))
hl.bind("SUPER + E", hl.dsp.exec_cmd("qpwgraph"))
