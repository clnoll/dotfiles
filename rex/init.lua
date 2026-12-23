-- Rex key bindings, carried over from the tmux shortcuts in .alacritty.toml.

-- Panes
rex.bind("cmd+up", "pane.focus", { direction = "up" })
rex.bind("cmd+down", "pane.focus", { direction = "down" })
rex.bind("cmd+right", "pane.focus", { direction = "right" })
rex.bind("cmd+left", "pane.focus", { direction = "left" })
rex.bind("cmd+enter", "pane.zoom")
rex.bind("cmd+x", "pane.close")
rex.bind("shift+cmd+-", "pane.split", { direction = "down" })
rex.bind("shift+cmd+\\", "pane.split", { direction = "right" })
rex.bind("cmd+s", "pane.copy_mode.enter")

-- Tabs
rex.bind("shift+cmd+=", "client.tab.new")
rex.bind("shift+cmd+right", "client.tab.next")
rex.bind("shift+cmd+left", "client.tab.previous")

-- Scrolling
rex.bind("shift+pageup", "client.scroll.page_up")
rex.bind("shift+pagedown", "client.scroll.page_down")
rex.bind("shift+home", "client.scroll.top")
rex.bind("shift+end", "client.scroll.bottom")
