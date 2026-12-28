SMODS.Enhancement {
    key = 'e1',
    atlas = 'enhncementsball',
    pos = {
        x = 0,
        y = 0
    },
    config = {
        extra = {
            bonus = 50,
            money = 3,
            hand = 1.5,
            mult = 2,
            check = 0,
            check2 = true
        }
    },
    default_weight = 0,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.bonus,
                card.ability.extra.mult,
                card.ability.extra.hand,
                card.ability.extra.money
            }
        }
    end,
    replace_base_card = true,
    no_rank = true,
    no_suit = true,
    always_scores = true,
    in_pool = function(self)
        return false
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            return {
                Xmult = card.ability.extra.mult,
                chips = card.ability.extra.bonus
            }
        end
        if context.main_scoring and context.cardarea == G.hand then
            card.ability.extra.check = 0
            return {
                Xmult = card.ability.extra.hand
            }
        end
        if context.end_of_round and context.cardarea == G.hand then
            card.ability.extra.check = card.ability.extra.check + 1
            if  card.ability.extra.check ~= 1 then
                return {
                    dollars = card.ability.extra.money
                }
            end
        end
    end
}