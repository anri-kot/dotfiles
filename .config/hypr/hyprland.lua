-- modules
require("defaults")
require("binds")
require("windowrules")
require("startup")

-- local bin
hl.env("PATH", os.getenv("HOME") .. "/.local/bin:" .. os.getenv("PATH"))

hl.monitor({
    output = "",
    mode = "1920x1080",
    position = "auto",
    scale = 1,
})

hl.config({
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
    },
    input = {
        kb_layout = "br",
        kb_variant = "abnt2",
        follow_mouse = 1,
        numlock_by_default = true,
        kb_options = "fkeys:basic_13-24",
    },
})

-- Helper to spawn any application on a specific workspace
local function spawn_on_workspace(app, workspace_num)
    hl.dsp.exec_cmd(string.format("[workspace %d] %s", workspace_num, app))
end
-- LAUNCHER
-- hl.window_rule({ match = { class = "^(Alacritty)$", title = "^(launch)$" }, float = true })
-- hl.window_rule({ match = { class = "^(Alacritty)$", title = "^(launch)$" }, size = "600 400" })
-- hl.window_rule({ match = { class = "^(Alacritty)$", title = "^(launch)$" }, center = true })
