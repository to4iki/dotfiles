-- Open LazyGit beside the focused pane.
local terminal = "com.superlogical.terminal"

local function open_lazygit(ctx)
  local anchor = assert(ctx.block_id, "Select a Rex terminal pane first")
  local process = assert(rex.block.call(terminal, "process", { block_id = anchor }))
  local cwd = assert((process.foreground or {}).cwd or (process.child or {}).cwd,
    "Cannot read the terminal's working directory")
  local launch = [[
    cd "$1" || exit 1
    if root=$(git rev-parse --show-toplevel 2>/dev/null); then
      cd "$root" || exit 1
    fi
    exec lazygit
  ]]
  return assert(rex.session.new_split{
    anchor_id = anchor,
    direction = "horizontal",
    side = "after",
    focus = true,
    layout = rex.layout.block{
      flavor = terminal .. ".shell",
      label = "LazyGit",
      options = { cwd = cwd, command = { "sh", "-c", launch, "rex-lazygit", cwd } },
    },
  })
end

rex.action{ name = "lazygit", title = "Open LazyGit in a split", run = open_lazygit }
rex.action{ name = "lazygit_here", title = "Open LazyGit for the current directory", run = open_lazygit }
rex.bind("ctrl+t>ctrl+g", "lazygit")
