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
-- rex.bind("cmd+s", "pane.copy_mode.enter")

-- Tabs
rex.bind("shift+cmd+=", "client.tab.new")
rex.bind("shift+cmd+right", "client.tab.next")
rex.bind("shift+cmd+left", "client.tab.previous")

-- -- Scrolling
-- rex.bind("shift+pageup", "client.scroll.page_up")
-- rex.bind("shift+pagedown", "client.scroll.page_down")
-- rex.bind("shift+home", "client.scroll.top")
-- rex.bind("shift+end", "client.scroll.bottom")

-- PR reviews: go to a step of the walkthrough in the focused pane.
rex.action{
  name = "review_step",
  title = "PR Review: Go to Step",
  run = function(ctx)
    local step = rex.ui.input{ title = "Go to walkthrough step", placeholder = "3" }
    if step == nil then return end
    local script = os.getenv("HOME") .. "/src/dotfiles/swiftbar_plugins/pr_reviews.1m.py"
    local result, err = rex.exec({ script, "jump", ctx.block_id, step }, { timeout = 20 })
    if result == nil then error(err, 0) end
    if not result.ok then error(result.stderr, 0) end
  end,
}
rex.bind("cmd+j", "review_step")

-- Reopen PR review walkthroughs after Rex restarts.
rex.set("resume.trust.delta", {
  command = { "delta", "tui" },
  flags = { ["-k"] = { "keep", values = 1 } },
  detect = true,
})
