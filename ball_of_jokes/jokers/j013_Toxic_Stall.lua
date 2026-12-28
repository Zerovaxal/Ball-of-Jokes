SMODS.Joker {
    key = 'j013',
    atlas = 'jokersball',
    pos = {
        x = 2,
        y = 1
    },
    config = {
        extra = {
            percentage = 25,
            allow = false
        }
    },
    blueprint_compat = false,
    rarity = 3,
    cost = 6,
    loc_vars = function(self, infoqueue, card)
        return {
            vars = {
                card.ability.extra.percentage
            }
        }
    end,
    calculate = function(self, card, context)
        if G.GAME.chips > G.GAME.extra_actual_chips_ball_of_jokes and G.GAME.chips < G.GAME.blind.chips and card.ability.extra.allow and not context.blueprint then
            G.GAME.extra_actual_chips_ball_of_jokes = G.GAME.chips
            card.ability.extra.allow = false
            return {
                message = localize('pain'),
                colour = G.C.RED,
                delay = 0.2,
                G.E_MANAGER:add_event(Event({
                    func = function()
                        ease_chips(G.GAME.chips + math.floor((G.GAME.blind.chips - G.GAME.chips) * card.ability.extra.percentage / 100))
                        save_run()
                        return true
                    end
                }))
            }
        end
        if context.joker_main and not context.blueprint then
            card.ability.extra.allow = true
        end
        if context.before and not context.blueprint then
            G.GAME.extra_actual_chips_ball_of_jokes = G.GAME.chips
        end
        if context.end_of_round and not context.blueprint then
            G.GAME.extra_actual_chips_ball_of_jokes = 0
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