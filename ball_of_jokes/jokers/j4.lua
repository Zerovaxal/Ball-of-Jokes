SMODS.Joker {
    key = 'j4',
    atlas = 'jokersball',
    pos = {
        x = 3,
        y = 0
    },
    config = {
        extra = {
        }
    },
    rarity = 2,
    cost = 8,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_steel
        return {
        }
    end,
    calculate = function(self, card, context)
        if context.before and not context.blueprint and #context.full_hand <= 4 then
            local cards = 0
            for _, scored in ipairs (context.full_hand) do
                if not scored:is_face() and not scored.get_id() == 14 then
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
                return {
                    message = 'Machine!',
                    colour = G.C.RED
                }
            end
        end
    end
}