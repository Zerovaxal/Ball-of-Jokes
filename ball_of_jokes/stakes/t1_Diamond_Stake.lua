SMODS.Stake {
    name = 'Diamond Stake',
    key = 't1',
    atlas = 'stakesball',
    sticker_atlas = 'stickersball',
    applied_stakes = { 'gold' },
    pos = {
        x = 0,
        y = 0
    },
    sticker_pos = {
        x = 0,
        y = 0
    },
    prefix_config = {
        applied_stakes = { mod = false },
        above_stake = { mod = false },
    },
    modifiers = function()
        G.GAME.modifiers.scaling = (G.GAME.modifiers.scaling or 1) + 1
    end,
    colour = G.C.BLUE,
    shiny = true,
}