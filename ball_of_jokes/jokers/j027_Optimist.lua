SMODS.Joker {
    key = 'j027',
    atlas = 'jokersball',
    pos = {
        x = 6,
        y = 2
    },
    config = {
        extra = {
            percentage = 50
        }
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.percentage
            }
        }
    end,
    rarity = 2,
    cost = 7,
    calculate = function(self, card, context)
        if context.after and SMODS.calculate_round_score(flames) > G.GAME.blind.chips * card.ability.extra.percentage / 100 and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({
                func = (function()
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            SMODS.add_card {
                                set = 'Tarot',
                                key_append = 'ballof_j027'
                            }
                            G.GAME.consumeable_buffer = 0
                            return true
                        end
                    }))
                    SMODS.calculate_effect({ message = localize('k_plus_tarot'), colour = G.C.PURPLE }, context.blueprint_card or card)
                    return true
                end)
            }))
            return nil, true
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