-- Rex config, migrated from Ghostty (~/.config/ghostty/config).

-- ghostty config:377 `keybind = shift+enter=text:\n` (newline, LF = ctrl+j)
rex.bind("shift+enter", "pane.send_key", { key = "ctrl+j" })
