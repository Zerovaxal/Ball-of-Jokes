SMODS.Joker {
    key = 'j018',
    atlas = 'jokersball',
    pos = {
        x = 7,
        y = 1
    },
    config = {
        extra = {
            scaling = 2,
            mult = 0,
            block = true
        }
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.scaling,
                card.ability.extra.mult
            }
        }
    end,
    rarity = 1,
    cost = 5,
    calculate = function(self, card, context)
        if context.end_of_round then
            card.ability.extra.block = true
        end
        if context.after and not context.blueprint then
            if card.ability.extra.block then
                card.ability.extra.block = false
            else
                local prev_mult = card.ability.extra.mult
                card.ability.extra.mult = math.max(0, card.ability.extra.mult - card.ability.extra.scaling)
                if card.ability.extra.mult ~= prev_mult then
                    return {
                        message = localize { type = 'variable', key = 'a_mult_minus', vars = { card.ability.extra.scaling } },
                        colour = G.C.RED
                    }
                end
            end
        end
        if context.discard and not context.blueprint and context.other_card == context.full_hand[#context.full_hand] then
            card.ability.extra.mult = card.ability.extra.mult + card.ability.extra.scaling
            return {
                message = localize { type = 'variable', key = 'a_mult', vars = { card.ability.extra.scaling } }
            }
        end
        if context.joker_main then
            return {
                mult = card.ability.extra.mult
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