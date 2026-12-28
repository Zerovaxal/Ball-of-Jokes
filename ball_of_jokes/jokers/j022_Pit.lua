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
            add = 10,
            ante_number = {1}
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
        if G.GAME.round_resets.ante < card.ability.extra.ante_number[1] then
            card.ability.extra.ante_number[1] = G.GAME.round_resets.ante
        end
        if context.individual and context.cardarea == G.play and context.other_card:is_suit("Spades") and not context.blueprint then
            return {
                chips = card.ability.extra.chips
            }
        end
        if context.discard and not context.other_card.debuff and context.other_card:is_suit("Spades") then
            card.ability.extra.chips = card.ability.extra.chips + card.ability.extra.add
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.CHIPS
            }
        end
        if G.GAME.round_resets.ante > card.ability.extra.ante_number[1] and not context.blueprint and card.ability.extra.chips > 0 then
            card.ability.extra.ante_number[1] = G.GAME.round_resets.ante
            card.ability.extra.chips = 0
            return {
                message = localize('k_reset'),
                colour = G.C.CHIPS
            }
        end
    end,
    in_pool = function(self, args)
        if not SMODS.Mods['ball_of_jokes'].config.enabled_basic then
            return false
        end
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}