-- See https://wiki.hypr.land/Configuring/Basics/Autostart/
-- Läuft einmalig beim Start von Hyprland (nicht bei jedem Config-Reload).

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("swaync")  -- Benachrichtigungen inkl. Verlauf/DND-Panel (ersetzt dunst)
    hl.exec_cmd("systemctl --user start hyprpolkitagent")  -- polkit-Dialoge (pkexec, z.B. input-remapper)
    -- input-remapper: der udev-Trigger läuft beim Boot vor der Session und scheitert
    -- ("before a user told the service about their session"), deshalb hier nachladen.
    -- Der Aufruf setzt auch das Config-Verzeichnis des Daemons.
    hl.exec_cmd("input-remapper-control --command autoload")
end)

-- Load configuration from ML4W Hyprland Settings App
-- (existiert nicht mehr -> hat beim Start nur einen "command not found"-Fehler geworfen)
-- hl.exec_cmd("~/.config/ml4w-hyprland-settings/hyprctl.sh")
