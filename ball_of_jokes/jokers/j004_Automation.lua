SMODS.Joker {
    key = 'j004',
    atlas = 'jokersball',
    pos = {
        x = 3,
        y = 0
    },
    config = {
        extra = {
            allow = true,
            text = localize('machine2')
        }
    },
    rarity = 2,
    cost = 7,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_steel
        return {
        }
    end,
    calculate = function(self, card, context)
        if context.before and card.ability.extra.allow then
            local cards = 0
            for _, scored in ipairs (context.scoring_hand) do
                if cards >= 3 then
                    break
                end
                if not scored:is_face() then
                    cards = cards + 1
                    scored:set_ability('m_steel', nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored:juice_up()
                            return true
                        end
                    }))
                end
            end
            if cards > 0 then
                card.ability.extra.allow = false
                card.ability.extra.text = localize('machine3')
                return {
                    message = localize('machine1'),
                    colour = G.C.RED
                }
            end
        end
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint and not card.ability.extra.allow then
            card.ability.extra.allow = true
            card.ability.extra.text = localize('machine2')
            return {
                message = localize('k_reset'),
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