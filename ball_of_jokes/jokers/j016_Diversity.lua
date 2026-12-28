SMODS.Joker {
    key = 'j016',
    atlas = 'jokersball',
    pos = {
        x = 5,
        y = 1
    },
    config = {
        extra = {
            mult = 0.75,
            current = {},
            last = {}
        }
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.mult,
                1 + card.ability.extra.mult * #card.ability.extra.last
            }
        }
    end,
    rarity = 2,
    cost = 7,
    calculate = function(self, card, context)
        if context.joker_main then
            if card.ability.extra.mult * #card.ability.extra.last > 0 then
                return {
                    Xmult = 1 + card.ability.extra.mult * #card.ability.extra.last
                }
            end
        end
        if context.debuff_hand and #card.ability.extra.last > 0 then
            for i = 1, #card.ability.extra.last do
                if next(context.poker_hands[card.ability.extra.last[i]]) then
                    return {
                        debuff = true
                    }
                end
            end
        end
        if context.before then
            if #card.ability.extra.current > 0 then
                for i = 1, #card.ability.extra.current do
                    if card.ability.extra.current[i] == context.scoring_name then
                        return
                    end
                end
            end
            card.ability.extra.current[#card.ability.extra.current + 1] = context.scoring_name
        end
        if context.starting_shop then
            card.ability.extra.last = card.ability.extra.current
            card.ability.extra.current = {}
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