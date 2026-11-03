SMODS.Joker {
    key = 'j3',
    atlas = 'j',
    pos = {
        x = 2,
        y = 0
    },
    config = {
        extra = {
            discards = 2,
        }
    },
    rarity = 2,
    cost = 8,
    loc_vars = function(self, infoqueue, card)
        return {
            vars = {
                card.ability.extra.discards
            }
        }
    end,
    add_to_deck = function(self, card, from_debuff)
        G.GAME.round_resets.discards = G.GAME.round_resets.discards + card.ability.extra.discards
        ease_discard(card.ability.extra.discards)
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.round_resets.discards = G.GAME.round_resets.discards - card.ability.extra.discards
        ease_discard(-card.ability.extra.discards)
    end,
    calc_dollar_bonus = function(self, card)
        return G.GAME.current_round.discards_left
    end
}