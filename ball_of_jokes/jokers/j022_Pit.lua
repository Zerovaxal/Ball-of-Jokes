SMODS.Joker {
    key = 'j022',
    atlas = 'jokersball',
    pos = {
        x = 1,
        y = 2
    },
    config = {
        extra = {
            chips = 0,
            add = 10
        }
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.chips,
                card.ability.extra.add
            }
        }
    end,
    rarity = 3,
    cost = 7,
    calculate = function(self, card, context)
        if context.discard and not context.blueprint and not context.other_card.debuff and context.other_card:is_suit('Spades') then
            card.ability.extra.chips = card.ability.extra.chips + card.ability.extra.add
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.CHIPS,
                delay = 0.45
            }
        end
        if context.individual and context.cardarea == G.play and context.other_card:is_suit("Spades") and card.ability.extra.chips > 0 then
            return {
                chips = card.ability.extra.chips
            }
        end
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint and card.ability.extra.chips > 0 then
            card.ability.extra.chips = 0
            return {
                message = localize('k_reset'),
                colour = G.C.CHIPS
            }
        end
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}