SMODS.Joker {
    key = 'j021',
    atlas = 'jokersball',
    pos = {
        x = 0,
        y = 2
    },
    config = {
        extra = {
            add_mult = 0.2
        }
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.add_mult
            }
        }
    end,
    rarity = 3,
    cost = 8,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card:is_suit('Hearts') then
            local count = 0
            for _, scored in ipairs (context.scoring_hand) do
                if not scored:is_suit('Hearts') then
                    count = count + 1
                end
            end
            if count > 0 then
                if context.other_card.debuff then
                    return {
                        message = localize('k_debuffed'),
                        colour = G.C.RED
                    }
                else
                    return {
                        x_mult = 1 + card.ability.extra.add_mult * count
                    }
                end
            end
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