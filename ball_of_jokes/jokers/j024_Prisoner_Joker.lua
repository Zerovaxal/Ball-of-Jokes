SMODS.Joker {
    key = 'j024',
    atlas = 'jokersball',
    pos = {
        x = 3,
        y = 2
    },
    config = {
        extra = {
            mult = 15,
            dollar = 1
        }
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.mult,
                card.ability.extra.dollar
            }
        }
    end,
    rarity = 2,
    cost = 8,
    calculate = function(self, card, context)
        if context.joker_main then
            if G.jokers.cards[1] == card then
                return {
                    mult = card.ability.extra.mult
                }
            else
                ease_dollars(card.ability.extra.dollar)
                return {
                    message = '+' .. tostring(card.ability.extra.dollar) .. '$',
                    colour = G.C.MONEY
                }
            end
        end
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}