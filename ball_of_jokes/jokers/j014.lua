SMODS.Joker {
    key = 'j014',
    atlas = 'jokersball',
    pos = {
        x = 3,
        y = 1
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { set = 'Infoqueue', key = 'ballof_joker_rates' }
        return {
            vars = {
            }
        }
    end,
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