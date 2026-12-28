SMODS.Joker {
    key = 'j025',
    atlas = 'jokersball',
    pos = {
        x = 4,
        y = 2
    },
    config = {
        extra = {
            X_mult = 1,
            add = 0.1,
            subtract = 0.3
        }
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.X_mult,
                card.ability.extra.add,
                card.ability.extra.subtract
            }
        }
    end,
    rarity = 2,
    cost = 7,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                xmult = card.ability.extra.X_mult
            }
        end
        if context.before and not context.blueprint and context.scoring_hand and #context.scoring_hand * card.ability.extra.add ~= card.ability.extra.subtract and card.ability.extra.X_mult + card.ability.extra.add * #context.scoring_hand - card.ability.extra.subtract > 1 then
            card.ability.extra.X_mult = card.ability.extra.X_mult + card.ability.extra.add * #context.scoring_hand - card.ability.extra.subtract
            return {
                message = localize { type = 'variable', key = 'a_xmult', vars = { card.ability.extra.X_mult } },
                colour = G.C.RED
            }
        elseif context.before and not context.blueprint and context.scoring_hand and #context.scoring_hand * card.ability.extra.add ~= card.ability.extra.subtract and card.ability.extra.X_mult > 1 then
            card.ability.extra.X_mult = 1
            return {
                message = localize { type = 'variable', key = 'a_xmult', vars = { card.ability.extra.X_mult } },
                colour = G.C.RED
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