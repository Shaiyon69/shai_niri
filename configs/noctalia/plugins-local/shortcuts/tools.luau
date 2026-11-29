--!nonstrict
-- Tools panel: one card per tool (Gamer Mode, LocalSend, Tailscale, Downloads, Proton Pass).

-- panel = a Noctalia panel id; home = a Home (control center) tab to open instead;
-- launcher = a launcher prefix to open the launcher with (Proton Pass is a launcher provider, not a panel).
local TOOLS = {
    { label = "Gamer Mode", note = "Performance, profiles, cleanup", glyph = "device-gamepad-2", panel = "nomadcxx/gamer-mode:main" },
    { label = "LocalSend", note = "Send files to nearby devices", glyph = "send", panel = "0rgl/localsend-plus:panel" },
    { label = "Tailscale", note = "Tailnet, peers, exit nodes", glyph = "network", panel = "davemhammer/tailscale:manager" },
    { label = "Downloads", note = "Video and audio from a link", glyph = "download", panel = "omerfuyar/media-downloader:panel" },
    { label = "Proton Pass", note = "Copy passwords and 2FA codes", glyph = "lock", launcher = "/pass" },
}

local function card(tool)
    return ui.row({
        align = "center",
        gap = 12,
        padding = 12,
        radius = 12,
        fill = "surface_container",
        onClick = function()
            if tool.launcher then
                noctalia.runAsync({ "noctalia", "msg", "panel-open", "launcher", tool.launcher })
            elseif tool.home then
                noctalia.runAsync({ "noctalia", "msg", "panel-toggle", "control-center", tool.home })
            else
                noctalia.togglePanel(tool.panel)
            end
        end,
    }, {
        ui.row({ width = 36, height = 36, radius = 18, align = "center", justify = "center", fill = "primary" }, {
            ui.glyph({ name = tool.glyph, size = 18, color = "on_primary" }),
        }),
        ui.column({ gap = 0, flexGrow = 1 }, {
            ui.label({ text = tool.label, fontWeight = "semibold" }),
            ui.label({ text = tool.note, fontSize = 11, color = "on_surface_variant" }),
        }),
        ui.glyph({ name = "chevron-right", size = 16, color = "on_surface_variant" }),
    })
end

function onOpen()
    local rows = {
        ui.row({ align = "center", gap = 8, paddingH = 4 }, {
            ui.label({ text = "Tools", fontSize = 15, fontWeight = "bold", flexGrow = 1 }),
            ui.button({ glyph = "close", variant = "ghost", onClick = function() panel.close() end }),
        }),
    }
    for _, tool in ipairs(TOOLS) do
        rows[#rows + 1] = card(tool)
    end
    panel.render(ui.column({ padding = 16, gap = 10 }, rows))
end
