-- Rex config (shipped from nix-config shared/rex/init.lua; apply edits with
-- `rex config reload` or prefix+r). Migrated from tmux (prefix ctrl+a), Herdr
-- and Ghostty.

-- Prefix passthrough: ctrl+a twice sends ctrl+a to the program.
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- Reload config
rex.bind("ctrl+a>r", "client.config.reload")

-- Tabs (tmux windows)
rex.bind("ctrl+a>ctrl+p", "client.tab.previous")
rex.bind("ctrl+a>ctrl+n", "client.tab.next")
rex.bind("ctrl+a>n", "client.tab.next")
rex.bind("ctrl+a>p", "client.tab.previous")
rex.bind("ctrl+a>c", "client.tab.new")

-- Sessions (Herdr workspaces / tmux sessions): ( ) cycle like tmux, s picks
-- one by name, shift+s switches host (local / surface).
rex.bind("ctrl+a>shift+9", "session.previous")
rex.bind("ctrl+a>shift+0", "session.next")
rex.bind("ctrl+a>s", "session.switch")
rex.bind("ctrl+a>shift+s", "client.host.switch")

-- Pane focus
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })

-- Splits
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })

-- Repeat mode (stands in for tmux `bind -r`): ctrl+a then ctrl+r enters,
-- enter or escape leaves.
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/h", "pane.focus", { direction = "left" })
rex.bind("repeat/j", "pane.focus", { direction = "down" })
rex.bind("repeat/k", "pane.focus", { direction = "up" })
rex.bind("repeat/l", "pane.focus", { direction = "right" })
rex.bind("repeat/n", "client.tab.next")
rex.bind("repeat/p", "client.tab.previous")
rex.bind("repeat/shift+9", "session.previous")
rex.bind("repeat/shift+0", "session.next")
