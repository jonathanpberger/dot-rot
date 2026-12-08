-- ABOUTME: Rex key bindings migrated from tmux, Herdr and iTerm2 configs.
-- ABOUTME: Uses ctrl+b as the prefix key for tab and reload sequences.

-- tmux (~/.tmux.conf)
rex.bind("ctrl+b>r", "client.config.reload")
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- Herdr (~/.config/herdr/config.toml)
rex.bind("ctrl+p", "session.previous")
rex.bind("ctrl+n", "session.next")
rex.bind("ctrl+b>1", "client.tab.goto", { index = 1 })
rex.bind("ctrl+b>2", "client.tab.goto", { index = 2 })
rex.bind("ctrl+b>3", "client.tab.goto", { index = 3 })
rex.bind("ctrl+b>4", "client.tab.goto", { index = 4 })
rex.bind("ctrl+b>5", "client.tab.goto", { index = 5 })
rex.bind("ctrl+b>6", "client.tab.goto", { index = 6 })
rex.bind("ctrl+b>7", "client.tab.goto", { index = 7 })
rex.bind("ctrl+b>8", "client.tab.goto", { index = 8 })
rex.bind("ctrl+b>9", "client.tab.goto", { index = 9 })

-- iTerm2 (GlobalKeyMap)
rex.bind("shift+enter", "pane.send_key", { key = "ctrl+j" })
