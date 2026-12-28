SMODS.Joker {
    key = 'j001',
    atlas = 'jokersball',
    pos = {
        x = 0,
        y = 0
    },
    config = {
        extra = {
            up = 1,
            max = 0,
            hands = nil
        }
    },
    rarity = 1,
    cost = 5,
    loc_vars = function(self, infoqueue, card)
        return {
            vars = {
                card.ability.extra.up
            }
        }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval and G.GAME.blind.boss then
            return {
                func = function()
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            for _, hand in ipairs(G.handlist) do
                                local data = G.GAME.hands[hand]
                                if (data.played or 0) >= card.ability.extra.max then
                                    card.ability.extra.hands = hand
                                    card.ability.extra.max = data.played or 0
                                end
                            end
                            if type(card.ability.extra.hands) == 'string' and G.GAME.hands[card.ability.extra.hands] then
                                SMODS.smart_level_up_hand(context.blueprint_card or card, card.ability.extra.hands, false, card.ability.extra.up)
                            end
                            return true
                        end
                    }))
                end,
                message = localize('k_level_up_ex'),
                colour = G.C.BLUE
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