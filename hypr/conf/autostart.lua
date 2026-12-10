-- ~/.config/hypr/conf/autostart.lua

hl.on("hyprland.start", function ()
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("noctalia")
    hl.exec_cmd("protonvpn connect")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("deepcool-digital-linux")
    hl.exec_cmd("systemctl --user enable --now pwsp-daemon")
end)
