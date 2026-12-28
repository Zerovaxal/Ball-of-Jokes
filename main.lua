--#region atlases
SMODS.Atlas {
    key = 'jokersball',
    path = 'SPRITESHEET_J.png',
    px = 71,
    py = 95
}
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
    prefix_config = { key = false }
}
--#endregion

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
local mod_config = SMODS.current_mod.config
SMODS.current_mod.config_tab = function()
    return {
        n = G.UIT.ROOT,
        config = { r = 0.1, align = "cm", padding = 0.16, colour = G.C.BLACK },
        nodes = {
            create_toggle({
                label = 'Basic aditions',
                ref_table = mod_config,
                ref_value = 'enabled_basic',
            })
        },
    }
end
--#endregion