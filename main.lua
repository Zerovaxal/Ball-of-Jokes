--#region file loading
local functions_ball = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "ball_of_jokes/functions")
for _, file in ipairs(functions_ball) do
    assert(SMODS.load_file("ball_of_jokes/functions/" .. file))()
end
local jokers_ball = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "ball_of_jokes/jokers")
for _, file in ipairs(jokers_ball) do
    assert(SMODS.load_file("ball_of_jokes/jokers/" .. file))()
end
local enhncements_ball = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "ball_of_jokes/enhancements")
for _, file in ipairs(enhncements_ball) do
    assert(SMODS.load_file("ball_of_jokes/enhancements/" .. file))()
end
local spectrals_ball = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "ball_of_jokes/spectrals")
for _, file in ipairs(spectrals_ball) do
    assert(SMODS.load_file("ball_of_jokes/spectrals/" .. file))()
end
local seals_ball = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "ball_of_jokes/seals")
for _, file in ipairs(seals_ball) do
    assert(SMODS.load_file("ball_of_jokes/seals/" .. file))()
end
local decks_ball = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "ball_of_jokes/decks")
for _, file in ipairs(decks_ball) do
    assert(SMODS.load_file("ball_of_jokes/decks/" .. file))()
end
local stakes_ball = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "ball_of_jokes/stakes")
for _, file in ipairs(stakes_ball) do
    assert(SMODS.load_file("ball_of_jokes/stakes/" .. file))()
end
--#endregion

--#region config
G.FUNCS.ballof_restart_option = function(args)
    SMODS.save_mod_config()
    SMODS.restart_game()
end
local mod_config = SMODS.current_mod.config
SMODS.current_mod.config_tab = function()
    return {
        n = G.UIT.ROOT,
        config = { r = 0.1, align = "cm", padding = 0.16, colour = G.C.BLACK },
        nodes = {
            create_toggle({
                label = 'Basic aditions (Restarts game)',
                ref_table = mod_config,
                ref_value = 'enabled_basic'
            }),
            create_toggle({
                label = 'Merged jokers (Restarts game)',
                ref_table = mod_config,
                ref_value = 'enabled_merged'
            }),
            create_toggle({
                label = 'Experimental designs (Restarts game)',
                ref_table = mod_config,
                ref_value = 'experimental'
            })
        },
    }
end
local last_config = {}
for k, v in pairs(SMODS.current_mod.config) do
    last_config[k] = v
end
SMODS.current_mod.save_mod_config = function(self)
    SMODS.save_mod_config(self)
    local needs_restart = false
    for k, v in pairs(self.config) do
        if last_config[k] ~= v then
            needs_restart = true
            break
        end
    end
    if needs_restart then
        SMODS.restart_game()
    end
end
--#endregion

--#region atlases
SMODS.Atlas {
    key = 'jokersball',
    path = 'SPRITESHEET_J.png',
    px = 71,
    py = 95
}
if SMODS.Mods['ball_of_jokes'].config.experimental then
    SMODS.Atlas {
        key = 'mjokersball',
        path = 'SPRITESHEET_MJ.png',
        px = 71,
        py = 95
    }
else
    SMODS.Atlas {
        key = 'mjokersball',
        path = 'SPRITESHEET_MJ2.png',
        px = 71,
        py = 95
    }
end
SMODS.Atlas {
    key = 'enhncementsball',
    path = 'SPRITESHEET_E.png',
    px = 71,
    py = 95
}
SMODS.Atlas {
    key = 'spectralsball',
    path = 'SPRITESHEET_S.png',
    px = 71,
    py = 95
}
SMODS.Atlas {
    key = 'sealsball',
    path = 'SPRITESHEET_C.png',
    px = 71,
    py = 95
}
SMODS.Atlas {
    key = 'decksball',
    path = 'SPRITESHEET_D.png',
    px = 71,
    py = 95
}
SMODS.Atlas {
    key = 'stakesball',
    path = 'SPRITESHEET_T.png',
    px = 29,
    py = 29
}
SMODS.Atlas {
    key = 'stickersball',
    path = 'SPRITESHEET_ST.png',
    px = 71,
    py = 95
}
SMODS.Atlas{
    key = "modicon",
    path = "I.png",
    px = 34,
    py = 34
}
SMODS.Atlas {
    key = "balatro",
    path = "balatro.png",
    px = 401,
    py = 216,
    prefix_config = { key = false },
    is_used_ballof = true
}
local main_menu_ref = Game.main_menu
function Game:main_menu(change_context)
    local ret = main_menu_ref(self, change_context)
    if G.SPLASH_LOGO then
        if G.SPLASH_LOGO.atlas.is_used_ballof then
            G.SPLASH_LOGO.T.w = G.SPLASH_LOGO.T.w * 1.2
            G.SPLASH_LOGO.T.h = G.SPLASH_LOGO.T.h * 1.2
            G.SPLASH_LOGO:set_alignment({
                major = G.title_top,
                type = 'cm',
                bond = 'Strong',
                offset = { x = 0, y = 0 }
            })
        end
    end
    return ret
end
--#endregion