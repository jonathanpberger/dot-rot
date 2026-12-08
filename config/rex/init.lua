-- ABOUTME: Rex key bindings migrated from tmux, Herdr and iTerm2 configs.
-- ABOUTME: Uses cmd+b as the prefix key so ctrl+b still reaches Herdr and tmux.

-- tmux (~/.tmux.conf)
rex.bind("cmd+b>r", "client.config.reload")

-- Herdr (~/.config/herdr/config.toml)
rex.bind("ctrl+p", "session.previous")
rex.bind("ctrl+n", "session.next")
rex.bind("cmd+b>1", "client.tab.goto", { index = 1 })
rex.bind("cmd+b>2", "client.tab.goto", { index = 2 })
rex.bind("cmd+b>3", "client.tab.goto", { index = 3 })
rex.bind("cmd+b>4", "client.tab.goto", { index = 4 })
rex.bind("cmd+b>5", "client.tab.goto", { index = 5 })
rex.bind("cmd+b>6", "client.tab.goto", { index = 6 })
rex.bind("cmd+b>7", "client.tab.goto", { index = 7 })
rex.bind("cmd+b>8", "client.tab.goto", { index = 8 })
rex.bind("cmd+b>9", "client.tab.goto", { index = 9 })

-- iTerm2 (GlobalKeyMap)
rex.bind("shift+enter", "pane.send_key", { key = "ctrl+j" })
