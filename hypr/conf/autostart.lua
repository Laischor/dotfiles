-- See https://wiki.hypr.land/Configuring/Basics/Autostart/
-- Läuft einmalig beim Start von Hyprland (nicht bei jedem Config-Reload).

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("dunst")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")  -- polkit-Dialoge (pkexec, z.B. input-remapper)
end)

-- Load configuration from ML4W Hyprland Settings App
-- (existiert nicht mehr -> hat beim Start nur einen "command not found"-Fehler geworfen)
-- hl.exec_cmd("~/.config/ml4w-hyprland-settings/hyprctl.sh")
