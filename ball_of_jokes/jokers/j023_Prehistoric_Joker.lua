SMODS.Joker {
    key = 'j023',
    atlas = 'jokersball',
    pos = {
        x = 2,
        y = 2
    },
    config = {
        extra = {
            mult = 10,
            increase = 2,
            base = 10,
            number = 3
        }
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.mult,
                card.ability.extra.increase,
                card.ability.extra.number
            }
        }
    end,
    rarity = 3,
    cost = 6,
    calculate = function(self, card, context)
        if context.joker_main and not context.blueprint then
            local count = 0
            for _, scored in ipairs (context.scoring_hand) do
                if scored:is_suit('Clubs') then
                    count = count + 1
                end
            end
            if count >= card.ability.extra.number then
                return {
                    mult = card.ability.extra.mult,
                    func = function()
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                card.ability.extra.mult = card.ability.extra.mult * card.ability.extra.increase
                                return true
                            end
                        }))
                    end
                }
            end
        elseif context.joker_main then
            local count = 0
            for _, scored in ipairs (context.scoring_hand) do
                if scored:is_suit('Clubs') then
                    count = count + 1
                end
            end
            if count >= card.ability.extra.number then
                return {
                    mult = card.ability.extra.mult
                }
            end
        end
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint and card.ability.extra.mult ~= card.ability.extra.base then
            card.ability.extra.mult = card.ability.extra.base
            return {
                message = localize('k_reset'),
                colour = G.C.RED
            }
        end
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}