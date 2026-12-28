SMODS.Joker {
    key = 'j019',
    atlas = 'jokersball',
    pos = {
        x = 8,
        y = 1
    },
    config = {
        extra = {
            previous = {0},
            payout = 3
        }
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.payout
            }
        }
    end,
    rarity = 1,
    cost = 5,
    calculate = function(self, card, context)
        if context.end_of_round then
            card.ability.extra.previous[1] = 0
        end
        if context.after then
            if card.ability.extra.previous[1] > SMODS.last_hand_score then
                G.GAME.dollar_buffer = (G.GAME.dollar_buffer or 0) + card.ability.extra.payout
                return {
                    dollars = card.ability.extra.payout,
                    func = function()
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                G.GAME.dollar_buffer = 0
                                return true
                            end
                        }))
                    end
                }
            else
                card.ability.extra.previous[1] = SMODS.last_hand_score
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