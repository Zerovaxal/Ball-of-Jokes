SMODS.Joker {
    key = 'j014',
    atlas = 'jokersball',
    pos = {
        x = 3,
        y = 1
    },
    blueprint_compat = false,
    rarity = 2,
    cost = 12,
    add_to_deck = function(self, card, from_debuff)
        G.GAME.rare_mod = (G.GAME.rare_mod or 1) * 2
        G.GAME.common_mod = (G.GAME.common_mod or 1) * 0.5
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.rare_mod = (G.GAME.rare_mod or 1) * 0.5
        G.GAME.common_mod = (G.GAME.common_mod or 1) * 2
    end
}