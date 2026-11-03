--#region atlases
SMODS.Atlas {
    key = 'j',
    path = 'SPRITESHEET.png',
    px = 71,
    py = 95
}
--#endregion

--#region file loading
local jokers_ball = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "ball_of_jokes/jokers")
for _, file in ipairs(jokers_ball) do
    assert(SMODS.load_file("ball_of_jokes/jokers/" .. file))()
end
--#endregion