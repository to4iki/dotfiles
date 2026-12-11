-- Open Yazi beside the focused pane.
local terminal = "com.superlogical.terminal"

local function open_yazi(ctx)
  local anchor = assert(ctx.block_id, "Select a Rex terminal pane first")
  local process = assert(rex.block.call(terminal, "process", { block_id = anchor }))
  local cwd = assert((process.foreground or {}).cwd or (process.child or {}).cwd,
    "Cannot read the terminal's working directory")
  return assert(rex.session.new_split{
    anchor_id = anchor,
    direction = "horizontal",
    side = "after",
    focus = true,
    layout = rex.layout.block{
      flavor = terminal .. ".shell",
      label = "Yazi",
      options = { cwd = cwd, command = { "yazi" } },
    },
  })
end

rex.action{ name = "yazi", title = "Open Yazi in a split", run = open_yazi }
rex.bind("ctrl+t>ctrl+y", "yazi")
