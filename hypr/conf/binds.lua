-- See https://wiki.hypr.land/Configuring/core/binds/
-- und https://wiki.hypr.land/Configuring/core/dispatchers/

-- SUPER key
local mainMod = "SUPER"

-- Actions
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("kitty"))                    -- Open Alacritty
hl.bind(mainMod .. " + Q",      hl.dsp.window.close())                       -- Close current window
hl.bind(mainMod .. " + M",      hl.dsp.exit())                               -- Exit Hyprland
hl.bind(mainMod .. " + E",      hl.dsp.exec_cmd("nautilus"))                 -- Opens the filemanager
hl.bind(mainMod .. " + T",      hl.dsp.window.float({ action = "toggle" }))  -- Toggle between tiling and floating window
hl.bind(mainMod .. " + F",      hl.dsp.window.fullscreen())                  -- Open the window in fullscreen
hl.bind(mainMod .. " + CTRL + RETURN", hl.dsp.exec_cmd("rofi -show drun"))   -- Open rofi
hl.bind(mainMod .. " + S",      hl.dsp.exec_cmd('grim -g "$(slurp)"'))
hl.bind(mainMod .. " + P",      hl.dsp.window.pseudo())                      -- dwindle
hl.bind(mainMod .. " + N",      hl.dsp.layout("togglesplit"))                -- dwindle
hl.bind(mainMod .. " + B",      hl.dsp.exec_cmd("brave"))                    -- Opens the browser
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("~/.config/hypr/reload-waybar.sh"))     -- Reload Waybar
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("~/.config/hypr/reload-hyprpaper.sh"))  -- Reload hyprpaper after changing the wallpaper
hl.bind(mainMod .. " + A",       hl.dsp.exec_cmd("~/.local/bin/audio-switcher"))             -- Audio-Ausgang waehlen
hl.bind(mainMod .. " + ALT + L", hl.dsp.exec_cmd("wlogout -b 4"))                       -- Power-Menue per Tastatur: l=Lock e=Exit s=Shutdown r=Reboot

hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1.4 @DEFAULT_AUDIO_SINK@ 5%+"))
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1.4 @DEFAULT_AUDIO_SINK@ 5%-"))
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl set 10%+"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 10%-"))
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))
hl.bind("XF86WLAN",              hl.dsp.exec_cmd("nmcli radio wifi toggle"))
hl.bind("XF86Refresh",           hl.dsp.exec_cmd("xdotool key F5"))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))   -- Move focus left
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))  -- Move focus right
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))     -- Move focus up
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))   -- Move focus down

-- Swap the focused window with the neighbour in that direction
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.swap({ direction = "left" }))   -- Swap with left
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.swap({ direction = "right" }))  -- Swap with right
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.swap({ direction = "up" }))     -- Swap with up
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.swap({ direction = "down" }))   -- Swap with down

-- Switch workspaces with mainMod + [0-9]
hl.bind(mainMod .. " + 1", hl.dsp.focus({ workspace = 1 }))   -- Switch to workspace 1
hl.bind(mainMod .. " + 2", hl.dsp.focus({ workspace = 2 }))
hl.bind(mainMod .. " + 3", hl.dsp.focus({ workspace = 3 }))
hl.bind(mainMod .. " + 4", hl.dsp.focus({ workspace = 4 }))
hl.bind(mainMod .. " + 5", hl.dsp.focus({ workspace = 5 }))
hl.bind(mainMod .. " + 6", hl.dsp.focus({ workspace = 6 }))
hl.bind(mainMod .. " + 7", hl.dsp.focus({ workspace = 7 }))
hl.bind(mainMod .. " + 8", hl.dsp.focus({ workspace = 8 }))
hl.bind(mainMod .. " + 9", hl.dsp.focus({ workspace = 9 }))
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))  -- Switch to workspace 10

-- Move active window to a workspace with mainMod + SHIFT + [0-9]
hl.bind(mainMod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = 1 }))   -- Move window to workspace 1
hl.bind(mainMod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = 2 }))
hl.bind(mainMod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = 3 }))
hl.bind(mainMod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = 4 }))
hl.bind(mainMod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = 5 }))
hl.bind(mainMod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = 6 }))
hl.bind(mainMod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = 7 }))
hl.bind(mainMod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = 8 }))
hl.bind(mainMod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = 9 }))
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))  -- Move window to workspace 10

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))  -- Scroll workspaces
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))  -- Scroll workspaces

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })  -- Move window
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })  -- Resize window
